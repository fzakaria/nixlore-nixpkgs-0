From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ax25-tools: enable strictDeps
Date: Fri, 05 Sep 2025 14:16:14 +0000
Message-ID: <440432.patch.1be5fea9b037@nixpkgs.nixlore.dev>
In-Reply-To: <440432@nixpkgs.nixlore.dev>
References: <440432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440432/commits/1be5fea9b037a1d867ea24530d2d6e077220f9df
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/ax25-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ax/ax25-tools/package.nix b/pkgs/by-name/ax/ax25-tools/package.nix
index 9f2f4c2b845b..12e4b8c450e6 100644
--- a/pkgs/by-name/ax/ax25-tools/package.nix
+++ b/pkgs/by-name/ax/ax25-tools/package.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
   pname = "ax25-tools";
   version = "0.0.10-rc5";
 
+  strictDeps = true;
+
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [ libax25 ];
