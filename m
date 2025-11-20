From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.rasdaemon: mark as broken
Date: Thu, 20 Nov 2025 11:38:45 +0000
Message-ID: <463451.patch.57d2a63b1106@nixpkgs.nixlore.dev>
In-Reply-To: <463451@nixpkgs.nixlore.dev>
References: <463451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463451/commits/57d2a63b1106999ce6436db91cc20bac967c1cc0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rasdaemon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/rasdaemon.nix b/nixos/tests/rasdaemon.nix
index d8fcc3c39f05..c8fc97808e50 100644
--- a/nixos/tests/rasdaemon.nix
+++ b/nixos/tests/rasdaemon.nix
@@ -3,6 +3,7 @@
   name = "rasdaemon";
   meta = {
     maintainers = [ ];
+    broken = true; # test timed out
   };
 
   nodes.machine =
