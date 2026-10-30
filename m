From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] 81voltd: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:49 +0000
Message-ID: <580913.patch.d0f7e969ffe8@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/d0f7e969ffe8223449f46911b7e385a6d7718dbf
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_8/_81voltd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_8/_81voltd/package.nix b/pkgs/by-name/_8/_81voltd/package.nix
index aa8e50a2628e..cd33feb567a2 100644
--- a/pkgs/by-name/_8/_81voltd/package.nix
+++ b/pkgs/by-name/_8/_81voltd/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
+    domain = "gitlab.nura.eco";
     owner = "modem";
     repo = "81voltd";
     tag = "v${finalAttrs.version}";
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Server-side implementation of the QMI IMS Data service";
-    homepage = "https://gitlab.postmarketos.org/modem/81voltd";
+    homepage = "https://gitlab.nura.eco/modem/81voltd";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "81voltd";
