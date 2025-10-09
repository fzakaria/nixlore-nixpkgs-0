From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homer: 25.09.1 -> 25.10.1
Date: Thu, 09 Oct 2025 22:15:32 +0000
Message-ID: <450467.patch.4fe0831d9536@nixpkgs.nixlore.dev>
In-Reply-To: <450467@nixpkgs.nixlore.dev>
References: <450467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450467/commits/4fe0831d9536f35670d7b0548afc5bd48dd62a7c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tag: https://github.com/bastienwirtz/homer/releases/tag/v25.10.1
---
 pkgs/by-name/ho/homer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index b1c8f9999a7b..f91d21ed24e1 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -11,12 +11,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "25.09.1";
+  version = "25.10.1";
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-MwDDnfp21MoQ9hh0+cjUo+sc+u69rx1K9ATbBB6RX78=";
+    hash = "sha256-5OWfWey6pFn+XUv9cvGoXD6ExKKFHL7PMTqqce7C7Q8=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
