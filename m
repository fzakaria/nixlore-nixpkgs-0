From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sunshine: enable strictDeps, __structuredAttrs
Date: Fri, 25 Sep 2026 21:45:35 +0000
Message-ID: <566972.patch.15ae3880a9e9@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972/commits/15ae3880a9e96a37ac48ce3003d0bb7840fbf553
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 023e25b47777c1a06557779351a0d04109801783)
---
 pkgs/by-name/su/sunshine/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index f0f38e9bdc55..42dc8d58ad8f 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -101,6 +101,9 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "sunshine";
   version = "2026.516.143833";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "LizardByte";
     repo = "Sunshine";
