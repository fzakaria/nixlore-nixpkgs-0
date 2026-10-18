From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samsung-exlink: 1.1.2 -> 1.2.1
Date: Sun, 18 Oct 2026 09:52:01 +0000
Message-ID: <575548.patch.45d8e229b7d6@nixpkgs.nixlore.dev>
In-Reply-To: <575548@nixpkgs.nixlore.dev>
References: <575548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575548/commits/45d8e229b7d6bacc68d8d10deba557ca3bbf1349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samsung-exlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/samsung-exlink/default.nix b/pkgs/development/python-modules/samsung-exlink/default.nix
index e5ce1be4ef59..32275d2a48dc 100644
--- a/pkgs/development/python-modules/samsung-exlink/default.nix
+++ b/pkgs/development/python-modules/samsung-exlink/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "samsung-exlink";
-  version = "1.1.2";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "samsung-exlink";
     tag = finalAttrs.version;
-    hash = "sha256-/WaMuB31N8b6I5+A0vuQ260XJmP4HuQdrHlJiVsNTYA=";
+    hash = "sha256-TURxefpsWB6nqU9smQBIU2STlZBLdAaZ3Fs4WGLPlMA=";
   };
 
   postPatch = ''
