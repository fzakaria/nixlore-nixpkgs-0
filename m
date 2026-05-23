From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] texlive.withPackages: enable strictDeps
Date: Sat, 23 May 2026 23:01:23 +0000
Message-ID: <523480.patch.d40578e2b169@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/d40578e2b169e5396f7a2d8dfd8c458f90382c5e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 35fcf111a44a..d6cd085286dd 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -474,6 +474,8 @@ lib.fix (
           builtins.attrValues nonEnvOutputs
         );
 
+        strictDeps = true;
+
         nativeBuildInputs = [
           makeWrapper
           libfaketime
