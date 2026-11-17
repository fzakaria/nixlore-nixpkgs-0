From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/53] dosfstools: enable strictDeps
Date: Tue, 17 Nov 2026 10:50:26 +0000
Message-ID: <589460.patch.09c2c81c6e35@nixpkgs.nixlore.dev>
In-Reply-To: <589460@nixpkgs.nixlore.dev>
References: <589460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589460/commits/09c2c81c6e35bdfa6f53f035f808f8544cf20c84
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index 4dd86a2c31d9..42f1dcf4355c 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.2";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "dosfstools";
