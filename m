From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 1.0.0-beta.14 -> 1.0.0-beta.18
Date: Tue, 14 Jul 2026 11:06:20 +0000
Message-ID: <541763.patch.7b096537afb9@nixpkgs.nixlore.dev>
In-Reply-To: <541763@nixpkgs.nixlore.dev>
References: <541763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541763/commits/7b096537afb97e911a57ec1ac5b209973c65ebc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://crates.io/crates/pijul/1.0.0-beta.18

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
(cherry picked from commit 2088290617775d1f6d3cd1bb154f6cf470e7942a)
---
 pkgs/by-name/pi/pijul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pijul/package.nix b/pkgs/by-name/pi/pijul/package.nix
index 6cec25019d44..75e35a8bf6f0 100644
--- a/pkgs/by-name/pi/pijul/package.nix
+++ b/pkgs/by-name/pi/pijul/package.nix
@@ -17,14 +17,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "pijul";
-  version = "1.0.0-beta.14";
+  version = "1.0.0-beta.18";
 
   src = fetchCrate {
     inherit (finalAttrs) version pname;
-    hash = "sha256-Ex8fCIcif2lmZ3ytLARwgGzEeq6GB2NDvwd96niDKbQ=";
+    hash = "sha256-vU41JiuxB6Bsi88st/tkt02054oN3HEN52pnLu5hMA4=";
   };
 
-  cargoHash = "sha256-yPzDzfD+QdhAXdyvzDV1z9HDe1mwF9cRCsliejr8H88=";
+  cargoHash = "sha256-Ach8wLBhZ3pA5+m910Gt+oftEaO3Mu/ii+bxgnla0ak=";
 
   # Tests require a TTY, which the Nix sandbox does not provide.
   doCheck = false;
