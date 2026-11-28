From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.55.0 -> 2.56.2
Date: Sat, 28 Nov 2026 08:37:52 +0000
Message-ID: <594497.patch.c118b761c7dd@nixpkgs.nixlore.dev>
In-Reply-To: <594497@nixpkgs.nixlore.dev>
References: <594497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594497/commits/c118b761c7ddc08a8b3074d9ebad42ac68458c53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/v2.55.0...v2.56.2

Changelog: https://github.com/resend/resend-python/releases/tag/v2.56.2
---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index 2ed55f1a6d69..9d03601afa43 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.55.0";
+  version = "2.56.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nREyyx+3tRLMZw4pv1GbqD6vAmrCf2RWqLXAD5zkQI0=";
+    hash = "sha256-7SHg/cFV12T0mrqRo2TaaFFhz+lH9cW9wJQg8nCzIHc=";
   };
 
   build-system = [ setuptools ];
