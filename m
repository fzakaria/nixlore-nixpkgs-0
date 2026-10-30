From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] msm-modem: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:54 +0000
Message-ID: <580913.patch.785aa6e24325@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/785aa6e2432518588a51aadf4c55435ca5527a4a
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msm-modem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/msm-modem/package.nix b/pkgs/by-name/ms/msm-modem/package.nix
index 1b7466e28c70..b9066450aaaf 100644
--- a/pkgs/by-name/ms/msm-modem/package.nix
+++ b/pkgs/by-name/ms/msm-modem/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "msm-modem";
     tag = finalAttrs.version;
     hash = "sha256-kKDqYrd7yI3beS7kMVN+xqTBfNC4NTUgch2t/rDM9LE=";
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Common support for Qualcomm MSM modems";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/msm-modem";
+    homepage = "https://gitlab.nura.eco/nura/msm-modem";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     platforms = lib.platforms.linux;
