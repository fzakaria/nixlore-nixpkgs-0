From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.djangorestframework: 3.16.1 -> 3.17.1
Date: Mon, 25 May 2026 09:50:02 +0000
Message-ID: <523937.patch.af4899c4e185@nixpkgs.nixlore.dev>
In-Reply-To: <523937@nixpkgs.nixlore.dev>
References: <523937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523937/commits/af4899c4e1858813803aa12848e8819eb92c77f0
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/encode/django-rest-framework/releases/tag/3.17.0
- https://github.com/encode/django-rest-framework/releases/tag/3.17.1

Assisted-by: OpenAI Codex (GPT-5)
---
 .../python-modules/djangorestframework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index f8b4577aa08b..b915ae89d2f9 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "djangorestframework";
-  version = "3.16.1";
+  version = "3.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = "django-rest-framework";
     tag = finalAttrs.version;
-    hash = "sha256-kjviZFuGt/x0RSc7wwl/+SeYQ5AGuv0e7HMhAmu4IgY=";
+    hash = "sha256-hDAtICtVFeEXRgR5Shb0IdVlLkpf/TBDWw+2cOLJTfw=";
   };
 
   build-system = [ setuptools ];
