From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clipse: use strictDeps and structuredAttrs
Date: Sat, 06 Jun 2026 00:51:54 +0000
Message-ID: <528630.patch.66e65fc82e5a@nixpkgs.nixlore.dev>
In-Reply-To: <528630@nixpkgs.nixlore.dev>
References: <528630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528630/commits/66e65fc82e5a8f04accdb695bffdff07346cc537
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index 6268cbb742c5..07920fd3aa08 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -33,6 +33,9 @@ buildGoModule (finalAttrs: {
     hash = "sha256-iDMHEhYuxspBYG54WivnVj2GfMxAc5dcrjNxtAMhsck=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   vendorHash = "sha256-LxwST4Zjxq6Fwc47VeOdv19J3g/DHZ7Fywp2ZvVR06I=";
 
   tags =
