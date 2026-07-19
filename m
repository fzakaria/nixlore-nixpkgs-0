From: "MATE-linux" <mdontsov2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] extera-next: enable strictDeps and structuredAttrs
Date: Sun, 19 Jul 2026 16:15:08 +0000
Message-ID: <543540.patch.ef57688b828e@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540/commits/ef57688b828e92400475e90dc6e6a5d70c786ebe
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extera-next/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index f73bff9792ca..f96f249a4311 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -35,6 +35,8 @@ flutter341.buildFlutterApplication (
   rec {
     pname = "extera-next";
     version = "unstable-2026-07-17";
+    strictDeps = true;
+    __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "ExteraApp";
