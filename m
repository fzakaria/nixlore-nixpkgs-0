From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] yudit: remove gone meta.changelog address
Date: Tue, 28 Apr 2026 08:37:32 +0000
Message-ID: <514355.patch.a19c689f2e54@nixpkgs.nixlore.dev>
In-Reply-To: <514355@nixpkgs.nixlore.dev>
References: <514355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514355/commits/a19c689f2e54ead6e420d091223990df0d6542f1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yudit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/yu/yudit/package.nix b/pkgs/by-name/yu/yudit/package.nix
index 4fb8cbd24ba9..51f34e80b4a9 100644
--- a/pkgs/by-name/yu/yudit/package.nix
+++ b/pkgs/by-name/yu/yudit/package.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Free Unicode plain-text editor for Unix-like systems";
     homepage = "https://www.yudit.org/";
-    changelog = "https://www.yudit.org/download/CHANGELOG.TXT";
     mainProgram = "yudit";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
