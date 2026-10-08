From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] ntlm_theft: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:48:00 +0000
Message-ID: <571869.patch.b309629f381a@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/b309629f381a389361fca4913f27425a20248b28
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntlm_theft/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntlm_theft/package.nix b/pkgs/by-name/nt/ntlm_theft/package.nix
index 1cb1b3c42ee1..01cb12388f02 100644
--- a/pkgs/by-name/nt/ntlm_theft/package.nix
+++ b/pkgs/by-name/nt/ntlm_theft/package.nix
@@ -18,8 +18,6 @@ python3Packages.buildPythonApplication {
     hash = "sha256-va1qDfQ0s1/VsZc9xCIqGBfI3EGl+sfYTvYDnJqFe+0=";
   };
 
-  __structuredAttrs = true;
-
   build-system = with python3Packages; [
     hatchling
   ];
