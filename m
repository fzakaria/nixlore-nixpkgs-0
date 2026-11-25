From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixpkgs-vet: 0.3.5 -> 0.0.0+multi-by-name
Date: Wed, 25 Nov 2026 05:30:31 +0000
Message-ID: <592831.patch.4777ed571ce7@nixpkgs.nixlore.dev>
In-Reply-To: <592831@nixpkgs.nixlore.dev>
References: <592831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592831/commits/4777ed571ce7c09cbf36c10136a9947a78e73852
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixpkgs-vet.json                        |  8 ++++++++
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 10 +++++-----
 2 files changed, 13 insertions(+), 5 deletions(-)
 create mode 100644 nixpkgs-vet.json

diff --git a/nixpkgs-vet.json b/nixpkgs-vet.json
new file mode 100644
index 000000000000..87fc8582af69
--- /dev/null
+++ b/nixpkgs-vet.json
@@ -0,0 +1,8 @@
+{
+  "package_sets": [
+    {
+      "by_name_subpath": "pkgs/by-name",
+      "attr_path": []
+    }
+  ]
+}
\ No newline at end of file
diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index bb662936aa73..99da027035c6 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixpkgs-vet";
-  version = "0.3.5";
+  version = "0.0.0+multi-by-name";
 
   src = fetchFromGitHub {
-    owner = "NixOS";
+    owner = "quantenzitrone";
     repo = "nixpkgs-vet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/nsrAxoZIVzpDFcg7m1frR6NrrmagHyxGfuQG7IunEw=";
+    rev = "bafbeff7510eb66dc5dc925afe82190d76dd8cfe";
+    hash = "sha256-TouxmNnE8kGldOq9tUJlwROW7SxKlWTZ/aG+GDynWSM=";
   };
 
-  cargoHash = "sha256-7B3xRkbHTLuz3SuhdCDeWyTAjmaNivTOKy/FwVUT1V8=";
+  cargoHash = "sha256-RVZ3HgTkDmu+lbrNxGw4oQIatJE3Td23bI71+Y8cUrw=";
 
   doCheck = false;
 
