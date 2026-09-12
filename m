From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nordvpn: add novalkun to maintainers
Date: Sat, 12 Sep 2026 13:26:10 +0000
Message-ID: <562592.patch.b00229ed53c5@nixpkgs.nixlore.dev>
In-Reply-To: <562592@nixpkgs.nixlore.dev>
References: <562592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562592/commits/b00229ed53c579f9b0bd964541bf09d9051425a0
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordvpn/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 9844684dddb0..20288ceefbcc 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -23,7 +23,10 @@ let
       homepage = "https://github.com/NordSecurity/nordvpn-linux";
       changelog = "${homepage}/releases/tag/${version}";
       license = lib.licenses.gpl3Only;
-      maintainers = with lib.maintainers; [ different-error ];
+      maintainers = with lib.maintainers; [
+        different-error
+        novalkun
+      ];
       platforms = lib.platforms.linux;
     };
 
