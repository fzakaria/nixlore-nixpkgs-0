From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] exo: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:02 +0000
Message-ID: <571869.patch.cecefb691eab@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/cecefb691eab29594e79c05fa708a9e0c6b3367d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 852ef7cd1ba6..21ac190c99f0 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -34,7 +34,6 @@ let
     version = "0.2.1";
     inherit src;
     pyproject = true;
-    __structuredAttrs = true;
 
     buildAndTestSubdir = "rust/exo_pyo3_bindings";
 
