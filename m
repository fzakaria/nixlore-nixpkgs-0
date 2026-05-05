From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weblate: relax on dateparser dependency
Date: Tue, 05 May 2026 10:03:24 +0000
Message-ID: <516807.patch.4f28883d2ecb@nixpkgs.nixlore.dev>
In-Reply-To: <516807@nixpkgs.nixlore.dev>
References: <516807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516807/commits/4f28883d2ecbb2a05f8ec800cc4e58b58ce4870a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: dateparser got bumped on 25.11
---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 9e9a45612d0c..f274823d0285 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -68,6 +68,7 @@ python.pkgs.buildPythonApplication rec {
     "cyrtranslit"
     "django-appconf"
     "urllib3"
+    "dateparser"
   ];
 
   dependencies =
