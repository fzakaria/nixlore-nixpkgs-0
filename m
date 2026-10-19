From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastpass-cli: 1.6.1 -> 1.6.2
Date: Mon, 19 Oct 2026 14:30:19 +0000
Message-ID: <576018.patch.29f189c65d52@nixpkgs.nixlore.dev>
In-Reply-To: <576018@nixpkgs.nixlore.dev>
References: <576018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576018/commits/29f189c65d52ad63419b5c35546760b81941e5f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lastpass-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lastpass-cli/package.nix b/pkgs/by-name/la/lastpass-cli/package.nix
index 1ebcd74f5c51..057ec76a9ca6 100644
--- a/pkgs/by-name/la/lastpass-cli/package.nix
+++ b/pkgs/by-name/la/lastpass-cli/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lastpass-cli";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "lastpass";
     repo = "lastpass-cli";
     rev = "v${version}";
-    sha256 = "sha256-Q0ZG5Ehg29STLeAerMoLfzjaH9JyPk7269RgiPmDJV8=";
+    sha256 = "sha256-ZMdjY5YmKNWQ07oFAnnw/fRKIzlnTvxH0qkQtDsSbU0=";
   };
 
   nativeBuildInputs = [
