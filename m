From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 01:38:27 +0000
Message-ID: <580341.patch.63c387e843cb@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341/commits/63c387e843cb8747307f2a51e758a0e63a00958b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..c145402a27ba 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
+    fetcherVersion = 5;
+    hash = "sha256-vfT7XfFxStx1+nBa5fHFhdAOJ7lTRR8a7OSvfl/ZzxA=";
   };
 
   nativeBuildInputs = [
