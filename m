From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ndstrim-rs: enable __structuredAttrs
Date: Sat, 11 Jul 2026 12:22:22 +0000
Message-ID: <540736.patch.e55d02dc2d46@nixpkgs.nixlore.dev>
In-Reply-To: <540736@nixpkgs.nixlore.dev>
References: <540736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540736/commits/e55d02dc2d46b563ce76d39bb0743df312a9ead5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndstrim-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nd/ndstrim-rs/package.nix b/pkgs/by-name/nd/ndstrim-rs/package.nix
index e51eaf195a70..cb59f36e4b64 100644
--- a/pkgs/by-name/nd/ndstrim-rs/package.nix
+++ b/pkgs/by-name/nd/ndstrim-rs/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ndstrim-rs";
   version = "0.2.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Nemris";
     repo = "ndstrim-rs";
