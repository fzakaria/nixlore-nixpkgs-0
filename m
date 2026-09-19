From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.litellm: httpx -> httpx2
Date: Sat, 19 Sep 2026 17:56:40 +0000
Message-ID: <565000.patch.e94bfa59e9b8@nixpkgs.nixlore.dev>
In-Reply-To: <565000@nixpkgs.nixlore.dev>
References: <565000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565000/commits/e94bfa59e9b8a53eed64227a182aae49e15f2335
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 1bc556f80e3f..32041f39ffd6 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -23,7 +23,7 @@
   google-genai,
   grpcio,
   gunicorn,
-  httpx,
+  httpx2,
   importlib-metadata,
   inquirerpy,
   jinja2,
@@ -102,7 +102,7 @@ buildPythonPackage rec {
     boto3
     click
     fastuuid
-    httpx
+    httpx2
     importlib-metadata
     jinja2
     jsonschema
