From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: modernize
Date: Sat, 28 Nov 2026 22:34:12 +0000
Message-ID: <594757.patch.2fa7e73a22ee@nixpkgs.nixlore.dev>
In-Reply-To: <594757@nixpkgs.nixlore.dev>
References: <594757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594757/commits/2fa7e73a22eed4034398450808664298f6124397
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bt/btop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index 6c849ce56144..031884d1aed2 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "btop";
   version = "1.4.8";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "aristocratos";
     repo = "btop";
