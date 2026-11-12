From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dosfstools: enable structuredAttrs
Date: Thu, 12 Nov 2026 15:48:28 +0000
Message-ID: <587246.patch.3bc80b6fc699@nixpkgs.nixlore.dev>
In-Reply-To: <587246@nixpkgs.nixlore.dev>
References: <587246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587246/commits/3bc80b6fc6992608758550700848bd62ada0e8f7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index f8bf650e174e..4dd86a2c31d9 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dosfstools";
   version = "4.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dosfstools";
     repo = "dosfstools";
