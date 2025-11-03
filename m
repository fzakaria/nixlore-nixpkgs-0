From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mtpaint: 3.50.01 -> 3.50.12
Date: Mon, 03 Nov 2025 16:42:01 +0000
Message-ID: <458153.patch.6492632ea5f3@nixpkgs.nixlore.dev>
In-Reply-To: <458153@nixpkgs.nixlore.dev>
References: <458153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458153/commits/6492632ea5f32e5ef5273be7b0ce1f8af220984d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtpaint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mt/mtpaint/package.nix b/pkgs/by-name/mt/mtpaint/package.nix
index 0ff7f39b9b97..6a51b3d0044e 100644
--- a/pkgs/by-name/mt/mtpaint/package.nix
+++ b/pkgs/by-name/mt/mtpaint/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "mtPaint";
-  version = "3.50.01";
+  version = "3.50.12";
 
   src = fetchFromGitHub {
     owner = "wjaguar";
     repo = "mtPaint";
-    rev = "a4675ff5cd9fcd57d291444cb9f332b48f11243f";
-    sha256 = "04wqxz8i655gz5rnz90cksy8v6m2jhcn1j8rzhqpp5xhawlmq24y";
+    rev = "7cae5d663ed835a365d89a535536c39e18862a83";
+    hash = "sha256-W/MQZ1WqoVMzyEd60rbvA8yieesDc/xfKqbYGZumi2U=";
   };
 
   nativeBuildInputs = [ pkg-config ];
