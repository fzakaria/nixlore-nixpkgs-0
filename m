From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastdds: 3.6.2 -> 3.6.3
Date: Thu, 26 Nov 2026 12:42:52 +0000
Message-ID: <593599.patch.420c02eb918e@nixpkgs.nixlore.dev>
In-Reply-To: <593599@nixpkgs.nixlore.dev>
References: <593599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593599/commits/420c02eb918e52896c972838cf311c12be70881a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2cd3414d1f9fc621e3ad1cb6b972161c2fdd101)
---
 pkgs/by-name/fa/fastdds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastdds/package.nix b/pkgs/by-name/fa/fastdds/package.nix
index b90014582b78..90f47b5603b9 100644
--- a/pkgs/by-name/fa/fastdds/package.nix
+++ b/pkgs/by-name/fa/fastdds/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastdds";
-  version = "3.6.2";
+  version = "3.6.3";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-DDS";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-17AxZwYPBhl+AyehWvNYP/if124GcmNfWJOD/yB+tgk=";
+    hash = "sha256-EiIp2aQLmsp7rq0jtg64p/qhynl+OD8KCWQpQ5Nq4hg=";
   };
 
   nativeBuildInputs = [
