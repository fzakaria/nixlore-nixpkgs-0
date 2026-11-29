From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: 7.91.3 -> 8.4.0
Date: Sun, 29 Nov 2026 07:13:16 +0000
Message-ID: <594919.patch.55dfce1fc38b@nixpkgs.nixlore.dev>
In-Reply-To: <594919@nixpkgs.nixlore.dev>
References: <594919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594919/commits/55dfce1fc38b4fb6186b598e7778b2507961ee10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posthog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 9d01ae68b801..ccb12451c603 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "posthog";
-  version = "7.91.3";
+  version = "8.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "posthog-v${finalAttrs.version}";
-    hash = "sha256-RfeCKz36+NTC08Y29KQ3Dz+TBzh4zD6opGw6sI04bPw=";
+    hash = "sha256-IMT/wPzjDofO6VUwnMmV6MkZu5dK0dQibpWmy1kPspM=";
   };
 
   build-system = [ setuptools ];
