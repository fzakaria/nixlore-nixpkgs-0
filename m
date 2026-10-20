From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rs-lxmf: 1.2.0 -> 1.3.0
Date: Tue, 20 Oct 2026 21:13:08 +0000
Message-ID: <576554.patch.9e18809b8f7a@nixpkgs.nixlore.dev>
In-Reply-To: <576554@nixpkgs.nixlore.dev>
References: <576554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576554/commits/9e18809b8f7a12fb2d614747908f6578ed5367eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs-lxmf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rs-lxmf/package.nix b/pkgs/by-name/rs/rs-lxmf/package.nix
index 577501c70477..f0fe4fd19479 100644
--- a/pkgs/by-name/rs/rs-lxmf/package.nix
+++ b/pkgs/by-name/rs/rs-lxmf/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rs-lxmf";
-  version = "1.2.0";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXMF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5YV/XHpBoqN+XoE6Nf/zqq9JRAcMZKqWLsseRqZVt6o=";
+    hash = "sha256-AVZoS97FQpB0iPLpIdab/Ao8mn+KGwQgiGlLsEOj/NY=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
-  cargoHash = "sha256-2/6e35IhetYXlN6M6ktrjWNZtIoURWMsWPeB6YSWmJo=";
+  cargoHash = "sha256-PWTVcpFamD8Mak/2+G2+JMkEwU4ApCgRPlLQ1mt81nA=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
