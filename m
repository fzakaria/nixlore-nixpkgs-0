From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_auth_mellon: 0.19.1 -> 0.19.2
Date: Tue, 01 Dec 2026 21:47:13 +0000
Message-ID: <596293.patch.d2dde931f568@nixpkgs.nixlore.dev>
In-Reply-To: <596293@nixpkgs.nixlore.dev>
References: <596293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596293/commits/d2dde931f56805399ef2fbaad5ae5213a8ad5323
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37f8728f3ab631a66487bd6df98f9d6d2ef607d5)
---
 pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix b/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
index 151e409c0a77..f630b49a2ba1 100644
--- a/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_auth_mellon/default.nix
@@ -20,13 +20,13 @@
 stdenv.mkDerivation rec {
 
   pname = "mod_auth_mellon";
-  version = "0.19.1";
+  version = "0.19.2";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "mod_auth_mellon";
     rev = "v${version}";
-    sha256 = "sha256-VcR+HZ5S7fLrGqT1SHCQLQw6v516G0x+wf8Wb5Sy4Gk=";
+    sha256 = "sha256-JOV0DaZ+ulwSoaVVueLGPvPpzH6MUn/uyPaNC33NSWw=";
   };
 
   nativeBuildInputs = [
