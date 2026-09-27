From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dts-lsp: 0.1.5 -> 0.1.7
Date: Sun, 27 Sep 2026 20:26:17 +0000
Message-ID: <567628.patch.47c86ae54ff3@nixpkgs.nixlore.dev>
In-Reply-To: <567628@nixpkgs.nixlore.dev>
References: <567628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567628/commits/47c86ae54ff3aaf2eafcc2731366f19618ac94e1
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dts-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
index 8e2d8786fd1a..93d2639e5247 100644
--- a/pkgs/by-name/dt/dts-lsp/package.nix
+++ b/pkgs/by-name/dt/dts-lsp/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dts-lsp";
-  version = "0.1.5";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "igor-prusov";
     repo = "dts-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-8wMY0o8ceVl5UTsSpXf44gbX1ipSuR50cQTRng+MuNk=";
+    hash = "sha256-d2yiJ8vP3DuwnHGe4dq3B72XouW07We3zy4SSrKUoBo=";
   };
 
-  cargoHash = "sha256-hZZcu3LaG4kkXJSF0uxHrdPB3YWB3hMv+jrMLMDp2aI=";
+  cargoHash = "sha256-533Eubyltz4aDpUNRB4s2wZQ1kAr7SrnMWntxnoNjHk=";
 
   passthru.updateScript = nix-update-script { };
 
