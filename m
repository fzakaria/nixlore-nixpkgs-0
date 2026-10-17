From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] multiqc: use python_0
Date: Sat, 17 Oct 2026 20:34:06 +0000
Message-ID: <575385.patch.9daf563f021f@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/9daf563f021f9f493d87001b4623afa3fcbab302
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiqc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index 862733e361fa..0885ee98a621 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     humanize
     importlib-metadata
     jinja2
-    kaleido
+    kaleido_0
     markdown
     natsort
     numpy
