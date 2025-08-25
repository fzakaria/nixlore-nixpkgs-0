From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evdevremapkeys: unstable-2021-05-04 -> 1.0.0
Date: Mon, 25 Aug 2025 23:12:31 +0000
Message-ID: <436929.patch.3d940d1c91cb@nixpkgs.nixlore.dev>
In-Reply-To: <436929@nixpkgs.nixlore.dev>
References: <436929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436929/commits/3d940d1c91cbdc9a6781089e82b55fd5ce8b71ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evdevremapkeys/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evdevremapkeys/package.nix b/pkgs/by-name/ev/evdevremapkeys/package.nix
index 2a9e1e44d200..42bad51d9351 100644
--- a/pkgs/by-name/ev/evdevremapkeys/package.nix
+++ b/pkgs/by-name/ev/evdevremapkeys/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonPackage {
   pname = "evdevremapkeys";
-  version = "unstable-2021-05-04";
+  version = "1.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
