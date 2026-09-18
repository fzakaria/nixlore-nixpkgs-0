From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/52] rvgl-launcher: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:44 +0000
Message-ID: <564645.patch.ed4ac72cc7e1@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/ed4ac72cc7e1d8fc3895bd7aa91988c88f7dc38e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rvgl-launcher/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
index 0df6a9d1fcdd..0c27808653ad 100644
--- a/pkgs/by-name/rv/rvgl-launcher/package.nix
+++ b/pkgs/by-name/rv/rvgl-launcher/package.nix
@@ -20,7 +20,6 @@ let
       hash = "sha256-Xq8gFE8rWMwufvZL5ZaWXbQ/Ls6nPGgmU3PjzFeQOuM=";
     };
 
-    strictDeps = true;
     __structuredAttrs = true;
 
     build-system = with python3Packages; [ setuptools ];
