From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] async-profiler: 4.5 -> 4.6
Date: Mon, 26 Oct 2026 07:48:39 +0000
Message-ID: <579117.patch.a34769ba5593@nixpkgs.nixlore.dev>
In-Reply-To: <579117@nixpkgs.nixlore.dev>
References: <579117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579117/commits/a34769ba5593d963c3be30020e711259be817574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/async-profiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/async-profiler/package.nix b/pkgs/by-name/as/async-profiler/package.nix
index 61eee0e56f03..eb351edd97da 100644
--- a/pkgs/by-name/as/async-profiler/package.nix
+++ b/pkgs/by-name/as/async-profiler/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "async-profiler";
-  version = "4.5";
+  version = "4.6";
 
   src = fetchFromGitHub {
     owner = "async-profiler";
     repo = "async-profiler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H3NBWyCjyuQkQ7HZ+B8ycBGIvQWdQDkx2SpQr+0gL08=";
+    hash = "sha256-gD/VSX65RDs4dqTM0daKUYy7UbNX0DYrPz2N32Nf8Nc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
