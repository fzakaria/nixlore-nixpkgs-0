From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: 0-unstable-2026-04-29 -> with-aml-v0.3.0-unstable-2026-04-29
Date: Mon, 15 Jun 2026 02:20:40 +0000
Message-ID: <531844.patch.cb002ec5d941@nixpkgs.nixlore.dev>
In-Reply-To: <531844@nixpkgs.nixlore.dev>
References: <531844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531844/commits/cb002ec5d941c5a2521af187d8fed044178b0c2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlvncc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index b2abde634167..c946c55271e6 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "0-unstable-2026-04-29";
+  version = "with-aml-v0.3.0-unstable-2026-04-29";
 
   src = fetchFromGitHub {
     owner = "any1";
