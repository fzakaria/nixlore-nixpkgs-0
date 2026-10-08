From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] glitchtip: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:14 +0000
Message-ID: <571869.patch.4538d8e9c0f7@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/4538d8e9c0f708b00a7075bde8233407fda739a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/django-allauth-async.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
index 41156cc792d1..13486dca5011 100644
--- a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -41,7 +41,6 @@ buildPythonPackage (finalAttrs: {
   pname = "django-allauth-async";
   version = "65.16.1.7";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
