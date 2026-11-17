From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: 7.91.1 -> 7.91.3
Date: Tue, 17 Nov 2026 17:17:12 +0000
Message-ID: <589586.patch.0fdc205d70d4@nixpkgs.nixlore.dev>
In-Reply-To: <589586@nixpkgs.nixlore.dev>
References: <589586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589586/commits/0fdc205d70d4be9af3d8b32c6eae2af7afe68119
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posthog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 0b81bb1ec63d..9d01ae68b801 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "posthog";
-  version = "7.91.1";
+  version = "7.91.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "posthog-v${finalAttrs.version}";
-    hash = "sha256-RPvsqWJXFoujwdO47FoJKEucOVFtxhWlBUaBzgpXRN8=";
+    hash = "sha256-RfeCKz36+NTC08Y29KQ3Dz+TBzh4zD6opGw6sI04bPw=";
   };
 
   build-system = [ setuptools ];
