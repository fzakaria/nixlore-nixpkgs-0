From: "Chenglun Hu" <chenglunhu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taoup: 1.1.23 -> 1.21
Date: Tue, 26 May 2026 04:55:42 +0000
Message-ID: <524312.patch.1ebbe1513100@nixpkgs.nixlore.dev>
In-Reply-To: <524312@nixpkgs.nixlore.dev>
References: <524312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524312/commits/1ebbe1513100ce4229e63cecf213b17c0b5db2f9
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taoup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taoup/package.nix b/pkgs/by-name/ta/taoup/package.nix
index 0e27af6a8608..98337f371a19 100644
--- a/pkgs/by-name/ta/taoup/package.nix
+++ b/pkgs/by-name/ta/taoup/package.nix
@@ -12,13 +12,13 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taoup";
   # nixpkgs-update: no auto update
-  version = "1.1.23";
+  version = "1.21";
 
   src = fetchFromGitHub {
     owner = "globalcitizen";
     repo = "taoup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9J46fKyeSZW71r67R8y9KVPeCH8fn27hOk/XpusqGmk=";
+    hash = "sha256-UHo3c+DQn77CJONy/QXM55rpIdhVkJbhR82tqmUltPQ=";
   };
 
   buildInputs = [
