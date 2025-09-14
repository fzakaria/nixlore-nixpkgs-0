From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-router: 0.7.6 -> 0.8.1
Date: Sun, 14 Sep 2025 09:00:08 +0000
Message-ID: <442857.patch.978d93162b8b@nixpkgs.nixlore.dev>
In-Reply-To: <442857@nixpkgs.nixlore.dev>
References: <442857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442857/commits/978d93162b8bf747e9b5bdcd2eb5582682b9e53f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-router/package.nix b/pkgs/by-name/li/linux-router/package.nix
index ba90165b2404..1f8d51d5401c 100644
--- a/pkgs/by-name/li/linux-router/package.nix
+++ b/pkgs/by-name/li/linux-router/package.nix
@@ -41,13 +41,13 @@
 
 stdenv.mkDerivation rec {
   pname = "linux-router";
-  version = "0.7.6";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "garywill";
     repo = "linux-router";
     tag = version;
-    hash = "sha256-iiIDWDPz8MBwsBcJAWVNeuGwaNJ7xh7gFfRqXTG4oGQ=";
+    hash = "sha256-tBrHuZKTf+7ABmE4FVYT9ny62CBa2A7va7OOFUsKJtM=";
   };
 
   nativeBuildInputs = [
