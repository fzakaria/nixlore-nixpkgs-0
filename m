From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.13 -> 1.0.14
Date: Wed, 04 Nov 2026 22:08:33 +0000
Message-ID: <583339.patch.430c80d90102@nixpkgs.nixlore.dev>
In-Reply-To: <583339@nixpkgs.nixlore.dev>
References: <583339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583339/commits/430c80d901024b76ea87cb050adbf350d77dcdbb
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v1.0.14
* diff: https://github.com/stalwartlabs/vandelay/compare/v1.0.13...v1.0.14
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index d67ce286fbdc..88ddace05bd4 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -8,14 +8,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.13";
+  version = "1.0.14";
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1NgdhoU+9nXHb+nfcxcJXHQMh2H9fefuPStKFHi/gww=";
+    hash = "sha256-NPqe2Ye6DrrhgFQCUkHYf+KR22DYt60QjFIwtUY692M=";
   };
-  cargoHash = "sha256-Py3lkHszaKJ/8DBdXQUhVK3YQPKknNi+irjej2oLc+I=";
+  cargoHash = "sha256-GAhW4Shsj1XlZe0ade6zHNjPaTy0+tfokNDGz6NiXrs=";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
   # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
