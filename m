From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pagecrypt: 0.1.2 -> 0.2.0
Date: Mon, 09 Mar 2026 13:46:50 +0000
Message-ID: <498235.patch.bafe1837caca@nixpkgs.nixlore.dev>
In-Reply-To: <498235@nixpkgs.nixlore.dev>
References: <498235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498235/commits/bafe1837caca1f037e3116705c98bcafd46a4c8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-pagecrypt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-pagecrypt/package.nix b/pkgs/by-name/md/mdbook-pagecrypt/package.nix
index 2dc4df32a5aa..8d76fb14f2df 100644
--- a/pkgs/by-name/md/mdbook-pagecrypt/package.nix
+++ b/pkgs/by-name/md/mdbook-pagecrypt/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-pagecrypt";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "Wybxc";
     repo = "mdbook-pagecrypt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pwEiqLJM4EXqt32j5h7aaJdcdauRtkvxSSu1wbtWr5E=";
+    hash = "sha256-JO6keFFTvpyE7Qefstxi1tZuyJcwqF/HD8hf3Mi/y4g=";
   };
 
-  cargoHash = "sha256-muhLJfOh5riSuymmu1NSemM+c+7Y1Ya/YG9TjFQgPkk=";
+  cargoHash = "sha256-+cw/F6JZAwhdUjdhGT3qfvAf8qZ7J4ftHsfRTz6McWE=";
 
   nativeBuildInputs = [ pkg-config ];
 
