From: "UwU 420" <164377175+uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] podman: 5.8.4 -> 5.8.6
Date: Tue, 18 Aug 2026 01:34:31 +0000
Message-ID: <553773.patch.453eb764bf6c@nixpkgs.nixlore.dev>
In-Reply-To: <553773@nixpkgs.nixlore.dev>
References: <553773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553773/commits/453eb764bf6c16a9d9f7cbd488fc6f13eb1bdb9b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/podman-container-tools/podman/compare/v5.8.4...v5.8.6

Changelog: https://github.com/podman-container-tools/podman/blob/v5.8.6/RELEASE_NOTES.md

Security advisory: https://github.com/podman-container-tools/podman/security/advisories/GHSA-fx76-2j3w-2mx6

Assisted-by: OpenAI Codex (GPT-5)
(cherry picked from commit 7f9ff4d0e1e1d2089ab6289726d9590962fd1173)
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 0f2c6f07607a..daaf786b9e0c 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -42,13 +42,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.4";
+  version = "5.8.6";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zhEtMZVKiv1L72EMlwgz8sHpmvhejGp98oW63aPj+rQ=";
+    hash = "sha256-a0m6y4Cwm395qYsDO0CFInUkm1AbGHCfBg3/RNMEoQs=";
   };
 
   patches = [
