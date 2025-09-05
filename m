From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ax25-apps: enable strictDeps
Date: Fri, 05 Sep 2025 14:26:27 +0000
Message-ID: <440435.patch.153215af4e4d@nixpkgs.nixlore.dev>
In-Reply-To: <440435@nixpkgs.nixlore.dev>
References: <440435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440435/commits/153215af4e4da965e0485a8ff2d85797e08c784a
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/ax25-apps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ax/ax25-apps/package.nix b/pkgs/by-name/ax/ax25-apps/package.nix
index 7c0b43d7f583..dc71602f686f 100644
--- a/pkgs/by-name/ax/ax25-apps/package.nix
+++ b/pkgs/by-name/ax/ax25-apps/package.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation {
   pname = "ax25-apps";
   version = "0.0.8-rc5-unstable-2021-05-13";
 
+  strictDeps = true;
+
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [
