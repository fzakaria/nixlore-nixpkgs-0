From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.12 -> 1.0.13
Date: Sun, 25 Oct 2026 23:42:52 +0000
Message-ID: <579019.patch.faab9f9c1bd0@nixpkgs.nixlore.dev>
In-Reply-To: <579019@nixpkgs.nixlore.dev>
References: <579019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579019/commits/faab9f9c1bd03f76aae8111c958563dc557a245c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/vandelay/compare/v1.0.12...v1.0.13
* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v1.0.13
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 54bf31dfe78f..d67ce286fbdc 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -8,14 +8,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.12";
+  version = "1.0.13";
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9bvheR4zLutIn8phClza8tpkE72L/hjZzroupnSk8ec=";
+    hash = "sha256-1NgdhoU+9nXHb+nfcxcJXHQMh2H9fefuPStKFHi/gww=";
   };
-  cargoHash = "sha256-w3Ux5EjpJlb1RnYz5IZVnagQ1lvIaNqnMuefEI02b/U=";
+  cargoHash = "sha256-Py3lkHszaKJ/8DBdXQUhVK3YQPKknNi+irjej2oLc+I=";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
   # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
