From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stakk: 3.0.9 -> 3.0.10
Date: Tue, 01 Dec 2026 20:49:01 +0000
Message-ID: <596253.patch.1129b17b6e02@nixpkgs.nixlore.dev>
In-Reply-To: <596253@nixpkgs.nixlore.dev>
References: <596253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596253/commits/1129b17b6e02dbd0e59bea6e469348c0e0963c90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stakk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
index 7de5b9ce3abe..4161fe83c6f0 100644
--- a/pkgs/by-name/st/stakk/package.nix
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stakk";
-  version = "3.0.9";
+  version = "3.0.10";
 
   src = fetchFromGitHub {
     owner = "glennib";
     repo = "stakk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LQNerXT9bb7kcTz9oGhhOKyy43Gc3bl50Dv4IJHrfH8=";
+    hash = "sha256-gsD0Ggl/C9WTt/dyBBlqSt6LqsaAAEmKBGwICcBn7p8=";
   };
 
-  cargoHash = "sha256-+4QLwx0wn8zMjj8/ulnYJjL+cettFmkksR7oftFLkqY=";
+  cargoHash = "sha256-BEQb54EZDa7hj4opoFLauxGTwUIbxazhCYqtdBjfj8s=";
 
   useNextest = true;
   # The forgejo transport tests build a reqwest client, which needs a CA bundle.
