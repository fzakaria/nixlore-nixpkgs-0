From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 1.123.22 -> 1.123.23 Not-cherry-picked-because: fixed on unstable by a new major version
Date: Fri, 06 Mar 2026 10:57:50 +0000
Message-ID: <497177.patch.c181528120b2@nixpkgs.nixlore.dev>
In-Reply-To: <497177@nixpkgs.nixlore.dev>
References: <497177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497177/commits/c181528120b21e9d181b2953134d31376a9e721c
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index edb78d685e46..33b4b6fcdfe7 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -18,20 +18,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "1.123.22";
+  version = "1.123.23";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-BOmKZGH6rHRoGSvJXQiMf953aBS21g/uCz+cnK6gm+4=";
+    hash = "sha256-titXxxegfr+vYxoFaq6MvvV6bBphlVocixfUbSR0K8s=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-6FpfOtClQN+/V5oQfIT385zX9zw3P9Pg/s848SmdA/4=";
+    hash = "sha256-+uL/31loW4o4B7h/xKC9Klm91kkEPf6T0L4EkTdeBLc=";
   };
 
   nativeBuildInputs = [
