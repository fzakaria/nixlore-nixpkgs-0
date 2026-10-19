From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow: 12.3.0 -> 13.0.0
Date: Mon, 19 Oct 2026 20:35:39 +0000
Message-ID: <576110.patch.42d662384601@nixpkgs.nixlore.dev>
In-Reply-To: <576110@nixpkgs.nixlore.dev>
References: <576110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576110/commits/42d6623846013d26dae31ae953076f6e326d46cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/13.0.0.html

Fixes:
CVE-2026-96639, CVE-2026-96644, CVE-2026-96637, CVE-2026-96643,
CVE-2026-96778, CVE-2026-96640, CVE-2026-96636, CVE-2026-96642,
CVE-2026-96638

GHSA-5x8w-8jj5-q52h, GHSA-8g5g-8vmr-9782, GHSA-462x-pgg6-55fp,
GHSA-c6hw-5grf-ff96, GHSA-p4wg-p73j-c528, GHSA-pchr-8j38-3x4p,
GHSA-332p-7hrc-92wf, GHSA-xcvg-w56q-r89m, GHSA-xvh5-g6gv-559v,
GHSA-q45j-58j2-45rg, GHSA-78g4-xqwv-q3g8, GHSA-4rr5-89j8-mwwm,
GHSA-f2g6-542v-9j58, GHSA-5xm2-6676-qcp9, GHSA-gg2r-wvfm-q9rx,
GHSA-wqgw-9xfh-qf2g, GHSA-jg86-v3jv-hrpm, GHSA-254f-3936-288h,
GHSA-rfgq-q3w2-pmv2, GHSA-xgh8-jp6q-p5x8, GHSA-22hg-r758-rrw9,
GHSA-74r2-7ff9-mjj2, GHSA-fc9g-5qg7-mf45, GHSA-27h8-gf7j-v5hc,
GHSA-cp9v-662q-vvx9, GHSA-j4m9-6w36-pw47, GHSA-7mwm-ghpf-9vrm,
GHSA-4558-3h8r-v8xp, GHSA-w889-685w-c8fh, GHSA-65qm-jvmh-6pqg,
GHSA-vx6w-vv9f-6gvg, GHSA-58r4-6rv3-gfh8

(cherry picked from commit 084270a6626c073552c98b0ac31660ada9bf3302)
---
 pkgs/development/python-modules/pillow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index e19a87b695eb..10e829a49b6f 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "pillow";
-  version = "12.3.0";
+  version = "13.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-pillow";
     repo = "pillow";
     tag = version;
-    hash = "sha256-kmUlgR+f75Y8DAKKPdEbchLLgg0m95oyVP53WTQni88=";
+    hash = "sha256-7FHwvgfT40qiHmvcJFZN/FlOECE0YiqOLBEYCMugk+4=";
   };
 
   build-system = [
