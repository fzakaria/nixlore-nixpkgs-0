From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: add license
Date: Tue, 08 Sep 2026 18:48:01 +0000
Message-ID: <561373.patch.8b24d0ee09fc@nixpkgs.nixlore.dev>
In-Reply-To: <561373@nixpkgs.nixlore.dev>
References: <561373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561373/commits/8b24d0ee09fcc3cfeccc5ad60c4fdd04d58c4dfc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highlight/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index 1e0ef0eea4e5..65109bbd4281 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -81,6 +81,7 @@ let
       changelog = "https://gitlab.com/saalen/highlight/-/blob/${finalAttrs.src.tag}/ChangeLog.adoc?ref_type=tags#user-content-highlight-${lib.versions.major finalAttrs.version}-${lib.versions.minor finalAttrs.version}";
       platforms = lib.platforms.unix;
       maintainers = [ ];
+      license = lib.licenses.gpl3Plus;
     };
   });
 
