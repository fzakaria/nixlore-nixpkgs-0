From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrak: 1.0.0 -> 1.2.0
Date: Sat, 28 Nov 2026 21:48:32 +0000
Message-ID: <594733.patch.14aa5661475b@nixpkgs.nixlore.dev>
In-Reply-To: <594733@nixpkgs.nixlore.dev>
References: <594733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594733/commits/14aa5661475b580439978b22a1c834a6b9711cf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index 0129b51e1692..d10dd303cef1 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comrak";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "kivikakk";
     repo = "comrak";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-N1VP7KcpLK/KEXoWpE/qUq2S0aPKxGOdoZYSwpFpQhM=";
+    sha256 = "sha256-xDzQu1sTJeYrqtXGf8MPi5Nz8AlYfGAsaXRVVaN76xU=";
   };
 
-  cargoHash = "sha256-KhQFBv4RsKjfCNxGenWikNDcrPercNd5y8NAvBnS9LA=";
+  cargoHash = "sha256-PvmYCT+o7839XkRazrFsdmFUe4HDhsPPPafTIu/wiEM=";
 
   nativeBuildInputs = [ pkg-config ];
 
