From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coin-utils: enable __structuredAttrs/strictDeps
Date: Sat, 07 Nov 2026 16:50:56 +0000
Message-ID: <584571.patch.5264bfa3beb8@nixpkgs.nixlore.dev>
In-Reply-To: <584571@nixpkgs.nixlore.dev>
References: <584571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584571/commits/5264bfa3beb82aaaaf88ccd9dfcdf8ec5966ae21
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coin-utils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coin-utils/package.nix b/pkgs/by-name/co/coin-utils/package.nix
index ac91868ea78d..ef8307ef846a 100644
--- a/pkgs/by-name/co/coin-utils/package.nix
+++ b/pkgs/by-name/co/coin-utils/package.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.11.13";
   pname = "coinutils";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "CoinUtils";
