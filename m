From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gurk-rs: modernize
Date: Mon, 20 Jul 2026 23:20:17 +0000
Message-ID: <544007.patch.17cc113109ff@nixpkgs.nixlore.dev>
In-Reply-To: <544007@nixpkgs.nixlore.dev>
References: <544007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544007/commits/17cc113109ffd255a2568513685fea5086ee1db6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurk-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index a67b2aa51e64..12158c125d87 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gurk-rs";
   version = "0.10.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "boxdot";
     repo = "gurk-rs";
