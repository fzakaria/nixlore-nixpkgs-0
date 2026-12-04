From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samrewritten: 1.6.5 -> 1.6.6
Date: Fri, 04 Dec 2026 00:20:59 +0000
Message-ID: <597275.patch.59281ab60886@nixpkgs.nixlore.dev>
In-Reply-To: <597275@nixpkgs.nixlore.dev>
References: <597275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597275/commits/59281ab608861d32daa2c999e3eff377b81c7670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index d180c9604532..5246fb1e4aa5 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samrewritten";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchFromGitHub {
     owner = "PaulCombal";
     repo = "SamRewritten";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DtcvAaON2qfeexj2lJaRFx1bromXoS9a9XbyKND98y0=";
+    hash = "sha256-bEQSXXyQM5RT3fQO9vvS6zPyAb7ZwgsbUhr07G3XjV0=";
   };
 
-  cargoHash = "sha256-D8wefWRSbWoohDqB8CdugdLxDGlY+uccS+j+c/9jkjw=";
+  cargoHash = "sha256-Sw7FrHG0O18Sv37cGpIW4Gxv2TleuVWxyGvvKQpLTMk=";
 
   # Tests require network access and a running Steam client. Skipping.
   doCheck = false;
