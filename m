From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-util: enable strictDeps
Date: Tue, 20 Oct 2026 10:50:19 +0000
Message-ID: <576336.patch.31c1c235becf@nixpkgs.nixlore.dev>
In-Reply-To: <576336@nixpkgs.nixlore.dev>
References: <576336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576336/commits/31c1c235becf20eda3ad960e9d2310ea538bc071
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-util/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/font-util/package.nix b/pkgs/by-name/fo/font-util/package.nix
index 7c18cef426ba..6e27bc59bb14 100644
--- a/pkgs/by-name/fo/font-util/package.nix
+++ b/pkgs/by-name/fo/font-util/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     util-macros
   ];
 
+  strictDeps = true;
+
   passthru = {
     updateScript = gitUpdater {
       rev-prefix = "font-util-";
