From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.eaf-browser: add Python dependency.
Date: Thu, 23 Oct 2025 04:00:01 +0000
Message-ID: <454765.patch.df0b96d06b82@nixpkgs.nixlore.dev>
In-Reply-To: <454765@nixpkgs.nixlore.dev>
References: <454765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454765/commits/df0b96d06b829be5310e4826d98931aee5d5176d
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/eaf-browser/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
index f804b2a65d32..005323cf11f0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
@@ -60,6 +60,7 @@ melpaBuild (finalAttrs: {
     eafPythonDeps =
       ps: with ps; [
         pysocks
+        pycookiecheat
       ];
   };
 
