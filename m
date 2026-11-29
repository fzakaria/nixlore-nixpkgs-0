From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catboost: modernize
Date: Sun, 29 Nov 2026 00:26:02 +0000
Message-ID: <594810.patch.bc23e2ecece4@nixpkgs.nixlore.dev>
In-Reply-To: <594810@nixpkgs.nixlore.dev>
References: <594810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594810/commits/bc23e2ecece4aa2e7cb0c2b79e7973ca0725d817
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/catboost/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index a562abe4d1dd..cb3a925e578e 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "catboost";
   version = "1.2.10";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "catboost";
     repo = "catboost";
