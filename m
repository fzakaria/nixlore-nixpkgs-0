From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] userhosts: 1.0.0 -> 1.0.1
Date: Tue, 18 Aug 2026 15:12:18 +0000
Message-ID: <553963.patch.ca4c742cb2a1@nixpkgs.nixlore.dev>
In-Reply-To: <553963@nixpkgs.nixlore.dev>
References: <553963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553963/commits/ca4c742cb2a1085d192b4e96ad65afccbe0692a3
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/userhosts/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/userhosts/package.nix b/pkgs/by-name/us/userhosts/package.nix
index ba1b7de253eb..8f083cf6f6c9 100644
--- a/pkgs/by-name/us/userhosts/package.nix
+++ b/pkgs/by-name/us/userhosts/package.nix
@@ -6,13 +6,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "userhosts";
-  version = "1.0.0";
+  version = "1.0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "figiel";
     repo = "hosts";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9uF0fYl4Zz/Ia2UKx7CBi8ZU8jfWoBfy2QSgTSwXo5A";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qpdwita1QDFGry5mNgg8pmbkVcjTzbEab742oEx6NYc=";
   };
 
   installFlags = [ "PREFIX=$(out)" ];
