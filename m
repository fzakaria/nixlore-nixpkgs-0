From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spark: 3.5.5 -> 4.0.1
Date: Sun, 07 Sep 2025 22:48:12 +0000
Message-ID: <441064.patch.07969eeb4d65@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064/commits/07969eeb4d65629e448854a6f3e02675a23845e1
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 329bca9896bb..3bb9625bf467 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6364,8 +6364,8 @@ with pkgs;
     spark_3_4
     ;
   spark3 = spark_3_5;
-  spark = spark3;
   spark4 = spark_4_0;
+  spark = spark_4_0;
 
   inherit
     ({
