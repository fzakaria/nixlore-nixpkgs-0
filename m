From: "felissedano" <contact@felissedano.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kopia-ui: fix desktop icon not showing
Date: Mon, 29 Sep 2025 16:29:33 +0000
Message-ID: <447225.patch.bf2ca35c92bd@nixpkgs.nixlore.dev>
In-Reply-To: <447225@nixpkgs.nixlore.dev>
References: <447225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447225/commits/bf2ca35c92bd8d0be7446e1fce7c8c53a6014e19
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopia-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kopia-ui/package.nix b/pkgs/by-name/ko/kopia-ui/package.nix
index 754bc9e9d1b9..4f9f4bebcbaf 100644
--- a/pkgs/by-name/ko/kopia-ui/package.nix
+++ b/pkgs/by-name/ko/kopia-ui/package.nix
@@ -73,7 +73,7 @@ buildNpmPackage {
       type = "Application";
       desktopName = "KopiaUI";
       comment = "Fast and secure open source backup.";
-      icon = "kopia-ui";
+      icon = "kopia";
       exec = "kopia-ui";
       categories = [ "Utility" ];
     })
