From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/49] immich-machine-learning: remove redundant structuredAttrs from immich-model
Date: Sat, 17 Oct 2026 12:32:03 +0000
Message-ID: <575230.patch.766e8927bba5@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/766e8927bba570f4fa0ab15add4559a1855bb95f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/immich-model.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/immich-model.nix b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
index cb70ca60a579..571c5f9e0b15 100644
--- a/pkgs/by-name/im/immich-machine-learning/immich-model.nix
+++ b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "immich-model";
   version = "0-unstable-2026-10-06";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "immich-app";
