From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.authcaptureproxy: 1.3.7 -> 1.3.9
Date: Wed, 18 Nov 2026 07:46:08 +0000
Message-ID: <589800.patch.968444eb7971@nixpkgs.nixlore.dev>
In-Reply-To: <589800@nixpkgs.nixlore.dev>
References: <589800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589800/commits/968444eb7971ed43167de1ff895c805f0cbb0483
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authcaptureproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
index 885730d583b8..6371a482e55a 100644
--- a/pkgs/development/python-modules/authcaptureproxy/default.nix
+++ b/pkgs/development/python-modules/authcaptureproxy/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "authcaptureproxy";
-  version = "1.3.7";
+  version = "1.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alandtse";
     repo = "auth_capture_proxy";
     tag = "v${version}";
-    hash = "sha256-3osyh4Er0bZ8dvOtDV1w66zOWuzECIWeL8M90gqi+D8=";
+    hash = "sha256-8R2CEj0Iqnr8tAEjV+N3J4rY2poWdayBjEhbTbpAwYg=";
   };
 
   nativeBuildInputs = [ poetry-core ];
