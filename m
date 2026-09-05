From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.9 -> 1.0.10
Date: Sat, 05 Sep 2026 15:42:13 +0000
Message-ID: <560237.patch.51216f937db4@nixpkgs.nixlore.dev>
In-Reply-To: <560237@nixpkgs.nixlore.dev>
References: <560237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560237/commits/51216f937db42152e98b8ac7718dd6c0ff0134e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 6e38ae53f659..cbd42efa32bd 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -8,14 +8,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.9";
+  version = "1.0.10";
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-55lCpF71LvCi5FLvU3rbVFMK8QDRrWRBWOXBwkvGfnY=";
+    hash = "sha256-Ai+rDNoBkt03GOQ+c3p4oTXKkyrsOa7LqWXi5tmXGR4=";
   };
-  cargoHash = "sha256-qENsyfJ+KshFDRY281mUz3PJKVvKqq2tp0QlL6jUqag=";
+  cargoHash = "sha256-eLr3f0xoKQZlTqmmipNsChXHa3C31vCv/VkNWNf+s/8=";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
   # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
