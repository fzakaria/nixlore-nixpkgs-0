From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temurin-bin: fix typo in generate-sources.py
Date: Wed, 17 Sep 2025 22:50:16 +0000
Message-ID: <443891.patch.e8c4475cb44d@nixpkgs.nixlore.dev>
In-Reply-To: <443891@nixpkgs.nixlore.dev>
References: <443891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443891/commits/e8c4475cb44d16319d516e9dad7aae15536f3ec1
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/generate-sources.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index 9a4e75dcb4fc..d2897bfa5558 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -59,7 +59,7 @@ def generate_sources(assets, feature_version, out):
 
 out = {}
 for feature_version in feature_versions:
-    # Default user-agenet is blocked by Azure WAF.
+    # Default user-agent is blocked by Azure WAF.
     headers = {'user-agent': 'nixpkgs-temurin-generate-sources/1.0.0'}
     resp = requests.get(f"https://api.adoptium.net/v3/assets/latest/{feature_version}/hotspot", headers=headers)
 
