From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brise: fix version
Date: Tue, 28 Jul 2026 23:27:49 +0000
Message-ID: <546872.patch.62b4783ce7bd@nixpkgs.nixlore.dev>
In-Reply-To: <546872@nixpkgs.nixlore.dev>
References: <546872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546872/commits/62b4783ce7bd7a3b13b238ce1813aa8e2815a58e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brise/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brise/package.nix b/pkgs/by-name/br/brise/package.nix
index c6fb6b1c7dc0..1d402e244731 100644
--- a/pkgs/by-name/br/brise/package.nix
+++ b/pkgs/by-name/br/brise/package.nix
@@ -6,8 +6,9 @@
 }:
 
 stdenv.mkDerivation {
+  # TODO deprecate in favor of "plum" (https://github.com/rime/plum)
   pname = "brise";
-  version = "unstable-2017-09-16";
+  version = "0-unstable-2016-12-02";
 
   src = fetchFromGitHub {
     owner = "rime";
