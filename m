From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server-library: fix src.tag
Date: Tue, 20 Oct 2026 20:00:20 +0000
Message-ID: <576527.patch.960d8f5663c1@nixpkgs.nixlore.dev>
In-Reply-To: <576527@nixpkgs.nixlore.dev>
References: <576527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576527/commits/960d8f5663c16178758e353652b88726e4be9639
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bad73281f816cad3642eef8bf919251974cabd99)
---
 pkgs/by-name/te/technitium-dns-server-library/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
index 509dd0af6058..3512e54a41b1 100644
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server-library/package.nix
@@ -14,7 +14,7 @@ buildDotnetModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
     repo = "TechnitiumLibrary";
-    tag = "dns-server-${finalAttrs.version}";
+    tag = "dns-server-v${finalAttrs.version}";
     hash = "sha256-fb5o4AlKFU/oPypD7T3sNoUdY7nHS4skGovDSLNzpI0=";
   };
 
