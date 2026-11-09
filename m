From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stakk: 3.0.6 -> 3.0.9
Date: Mon, 09 Nov 2026 13:51:32 +0000
Message-ID: <585477.patch.b71e950f3ee3@nixpkgs.nixlore.dev>
In-Reply-To: <585477@nixpkgs.nixlore.dev>
References: <585477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585477/commits/b71e950f3ee30689e463a6a1e6e31701cc847725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stakk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
index 9d4c25be43f0..7de5b9ce3abe 100644
--- a/pkgs/by-name/st/stakk/package.nix
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stakk";
-  version = "3.0.6";
+  version = "3.0.9";
 
   src = fetchFromGitHub {
     owner = "glennib";
     repo = "stakk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wu7qyGF+FY1j6tx24jCs9wi+MtdmZEHOMioWqUXLPek=";
+    hash = "sha256-LQNerXT9bb7kcTz9oGhhOKyy43Gc3bl50Dv4IJHrfH8=";
   };
 
-  cargoHash = "sha256-Mxd/DVXFP5YarR3HuV8d6eFW9Dma0qdwC1DlD1vLGO4=";
+  cargoHash = "sha256-+4QLwx0wn8zMjj8/ulnYJjL+cettFmkksR7oftFLkqY=";
 
   useNextest = true;
   # The forgejo transport tests build a reqwest client, which needs a CA bundle.
