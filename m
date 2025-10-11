From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/90] nixos/keter: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:33 +0000
Message-ID: <450933.patch.1aa9c55b1637@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/1aa9c55b1637622737fbde6aabe9fb52ca63125e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/keter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
index 5dec058f661a..dbac304f85dd 100644
--- a/nixos/modules/services/web-servers/keter/default.nix
+++ b/nixos/modules/services/web-servers/keter/default.nix
@@ -26,7 +26,7 @@ in
     '';
 
     root = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/keter";
       description = "Mutable state folder for keter";
     };
