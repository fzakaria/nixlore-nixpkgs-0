From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weblate: sync with upstreams pyproject.toml
Date: Tue, 17 Feb 2026 04:22:28 +0000
Message-ID: <491275.patch.1891da5c45cc@nixpkgs.nixlore.dev>
In-Reply-To: <491275@nixpkgs.nixlore.dev>
References: <491275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491275/commits/1891da5c45cc698f3a945ad1d85b809080747130
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index ec57bb40499e..352bf4872b0e 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -94,7 +94,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "certifi"
     "crispy-bootstrap5"
-    "urllib3"
   ];
 
   dependencies =
@@ -123,9 +122,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       django-cors-headers
       django-crispy-forms
       django-filter
-      django-redis
-      django-otp
       django-otp-webauthn
+      django-otp
+      django-redis
       django
       djangorestframework-csv
       djangorestframework
@@ -157,6 +156,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       qrcode
       rapidfuzz
       redis
+      regex
       requests
       ruamel-yaml
       sentry-sdk
@@ -188,7 +188,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       aliyun-python-sdk-core
     ];
     amazon = [ boto3 ];
-    # antispam = [ python-akismet ];
     # gelf = [ logging-gelf ];
     # gerrit = [ git-review ];
     google = [
