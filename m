From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: 2.3.1 -> 2.3.2
Date: Mon, 06 Apr 2026 12:20:11 +0000
Message-ID: <507252.patch.e8e983860569@nixpkgs.nixlore.dev>
In-Reply-To: <507252@nixpkgs.nixlore.dev>
References: <507252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507252/commits/e8e98386056955a912dde07b8fe1a5a77b209e31
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echidna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index e23895064382..8c065d6689f4 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -11,13 +11,13 @@
 
 haskellPackages.mkDerivation rec {
   pname = "echidna";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "echidna";
     tag = "v${version}";
-    sha256 = "sha256-Zopkqc01uUccJzdjP+qmHHZzB2iXK0U0fQi6EhgCRKg=";
+    sha256 = "sha256-ufVFbAmgxAv98GkNCmV7nTcS5PqeAo4RCNeoulMOQp4=";
   };
 
   isExecutable = true;
