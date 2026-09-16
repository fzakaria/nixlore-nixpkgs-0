From: "Mike Erickson" <mike.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: update non-studio hash
Date: Wed, 16 Sep 2026 19:17:50 +0000
Message-ID: <564000.patch.c08537a0b5fa@nixpkgs.nixlore.dev>
In-Reply-To: <564000@nixpkgs.nixlore.dev>
References: <564000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564000/commits/c08537a0b5faf4b3b9f142f05f57c0352cdb4a5e
X-GitHub-Login: mee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 26be7f99cfc8..58618dddba1d 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -80,7 +80,7 @@ let
               if studioVariant then
                 "sha256-D5RjUukwKMpULrDfMJOPsPWW9FxhQ/IUMh76u5JLytA="
               else
-                "sha256-bQ4Yag4xfIF9Fs0UVKaYFhObMsAof5n+Sy4osw35a9g=";
+                "sha256-+3SB32EHpH9/0hM3h8CrO6f7V4ZAmxUFh3P8m6QDeO0=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
