From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: relax on requests
Date: Wed, 06 May 2026 12:06:25 +0000
Message-ID: <517289.patch.420a6ec957be@nixpkgs.nixlore.dev>
In-Reply-To: <517289@nixpkgs.nixlore.dev>
References: <517289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517289/commits/420a6ec957beca6adc617f1b8e61814b434ef3eb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index f274823d0285..3a5a6620cd4d 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -69,6 +69,7 @@ python.pkgs.buildPythonApplication rec {
     "django-appconf"
     "urllib3"
     "dateparser"
+    "requests"
   ];
 
   dependencies =
