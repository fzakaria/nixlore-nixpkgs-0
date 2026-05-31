From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] jerryscript: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:14 +0000
Message-ID: <526206.patch.cf1d80fcbd8b@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/cf1d80fcbd8bbd38b9cd24d517cf9a9c377a0a1d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jerryscript/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/je/jerryscript/package.nix b/pkgs/by-name/je/jerryscript/package.nix
index 0dcec30c9627..4d2e8a4b8475 100644
--- a/pkgs/by-name/je/jerryscript/package.nix
+++ b/pkgs/by-name/je/jerryscript/package.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
       "libjerry-port"
     ];
     maintainers = with lib.maintainers; [
-      RossSmyth
       wishstudio
     ];
   };
