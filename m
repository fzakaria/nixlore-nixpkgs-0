From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] immich-machine-learning: enable __structuredAttrs
Date: Fri, 25 Sep 2026 12:23:24 +0000
Message-ID: <566831.patch.339443fcbf65@nixpkgs.nixlore.dev>
In-Reply-To: <566831@nixpkgs.nixlore.dev>
References: <566831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566831/commits/339443fcbf65dcb6e514c1a3adc17d7d25f8f35f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd188c7891a85684665388879f5d6db62ae63163)
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index d56a22565a18..dc1986098909 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -16,6 +16,8 @@ python.pkgs.buildPythonApplication rec {
   src = "${immich.src}/machine-learning";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   pythonRelaxDeps = [
     "huggingface-hub"
     "numpy"
