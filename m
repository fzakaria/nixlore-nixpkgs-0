From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: relax django-otp version constraints
Date: Sat, 24 Jan 2026 11:55:01 +0000
Message-ID: <483342.patch.530e979e9866@nixpkgs.nixlore.dev>
In-Reply-To: <483342@nixpkgs.nixlore.dev>
References: <483342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483342/commits/530e979e9866db4a83ae87cf403d086835223645
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version has already been bumped upstream:

https://github.com/pretix/pretix/pull/5779
---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 7c81b57c8346..194cd97887a5 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -90,6 +90,7 @@ python.pkgs.buildPythonApplication rec {
     "django-formset-js-improved"
     "django-i18nfield"
     "django-localflavor"
+    "django-otp"
     "django-phonenumber-field"
     "dnspython"
     "drf_ujson2"
