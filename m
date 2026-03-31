From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia-shell: 4.7.1 -> 4.7.5
Date: Tue, 31 Mar 2026 21:25:37 +0000
Message-ID: <505468.patch.81ac01742477@nixpkgs.nixlore.dev>
In-Reply-To: <505468@nixpkgs.nixlore.dev>
References: <505468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505468/commits/81ac017424770e41077ee181425b5936c19036cc
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bump `noctalia-shell` from 4.7.1 to 4.7.5

resolves #505468
---
 pkgs/by-name/no/noctalia-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
index f12557168d6f..d8c138bb03d6 100644
--- a/pkgs/by-name/no/noctalia-shell/package.nix
+++ b/pkgs/by-name/no/noctalia-shell/package.nix
@@ -68,13 +68,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "noctalia-shell";
-  version = "4.7.1";
+  version = "4.7.5";
 
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "noctalia-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h5jMVGjgrfVPufMG3AMj/HGfU/EqU/4WEK7HCKhMN2E=";
+    hash = "sha256-0xoCuJSRSWcn4mCX382lCxqLbnuOrrqS4dOcdpoUmZg=";
   };
 
   nativeBuildInputs = [
