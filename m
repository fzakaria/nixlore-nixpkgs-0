From: "Euclid Projects" <e.hasanov.250194@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Fix workflow YAML indentation
Date: Tue, 04 Aug 2026 03:14:41 +0000
Message-ID: <549013.patch.4bbceb0bbb36@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/4bbceb0bbb36ad0fabef1f3a902bda95a2848708
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/iso.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/iso.yml b/.github/workflows/iso.yml
index ddd065717bb3..91fb44c350e9 100644
--- a/.github/workflows/iso.yml
+++ b/.github/workflows/iso.yml
@@ -46,7 +46,7 @@ jobs:
             exit 1
           fi
 
-            - name: Prepare ISO artifact
+      - name: Prepare ISO artifact
         run: |
           rm -rf artifact
           mkdir -p artifact
