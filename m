From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] adcskiller: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:46 +0000
Message-ID: <559749.patch.11196962f55e@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/11196962f55e446988f0f127c63593cba69ca9d0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adcskiller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index f7fc354e5cb5..27a7f67ab94d 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -41,6 +41,6 @@ python3.pkgs.buildPythonApplication {
     homepage = "https://github.com/grimlockx/ADCSKiller";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ exploitoverload ];
-    mainProgram = "ADCSKiller";
+    mainProgram = "adcskiller";
   };
 }
