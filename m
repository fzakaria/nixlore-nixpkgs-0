From: "Hawken Rives" <hawkrives@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_cargo-typify:_0.5.0_=E2=86=92_0.6.1?=
Date: Tue, 21 Apr 2026 20:50:53 +0000
Message-ID: <512188.patch.fad918d9e6a8@nixpkgs.nixlore.dev>
In-Reply-To: <512188@nixpkgs.nixlore.dev>
References: <512188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512188/commits/fad918d9e6a85dd70ca388d633110c8cb4526563
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oxidecomputer/typify/blob/main/CHANGELOG.adoc#0-6-1-released-2026-02-10
---
 pkgs/by-name/ca/cargo-typify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index 6fe2eab2aa1b..e9b84a88192e 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-typify";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "typify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-czVxvsRhKnNnvPmONF+pTzZG1tizfCCbThgPhaI8TLo=";
+    hash = "sha256-tsZY+Ygh+9xOOAKcNh2U2k47o+uNAC2zguL+qW/wiqg=";
   };
 
-  cargoHash = "sha256-7z/gWIl2HqEkpRcWXZv6QQmLdJVJQfY7VCVP2ik5Mps=";
+  cargoHash = "sha256-K5Fj261Jh+NVipR71cYo5CqHx31czfgs6kr6uifHvaw=";
 
   nativeBuildInputs = [
     rustfmt
