From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.10 -> 1.0.12
Date: Mon, 12 Oct 2026 23:16:39 +0000
Message-ID: <573412.patch.5ae2896e1b8d@nixpkgs.nixlore.dev>
In-Reply-To: <573412@nixpkgs.nixlore.dev>
References: <573412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573412/commits/5ae2896e1b8de0f39a8d800291e0d0b970e46215
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v1.0.12
* diff: https://github.com/stalwartlabs/vandelay/compare/v1.0.10...v1.0.12
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index c23f0706c0bd..54bf31dfe78f 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -8,14 +8,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.10";
+  version = "1.0.12";
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ai+rDNoBkt03GOQ+c3p4oTXKkyrsOa7LqWXi5tmXGR4=";
+    hash = "sha256-9bvheR4zLutIn8phClza8tpkE72L/hjZzroupnSk8ec=";
   };
-  cargoHash = "sha256-eLr3f0xoKQZlTqmmipNsChXHa3C31vCv/VkNWNf+s/8=";
+  cargoHash = "sha256-w3Ux5EjpJlb1RnYz5IZVnagQ1lvIaNqnMuefEI02b/U=";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
   # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
