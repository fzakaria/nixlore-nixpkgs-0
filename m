From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost: boost189 -> boost191
Date: Fri, 29 May 2026 14:47:47 +0000
Message-ID: <525607.patch.ed1941542184@nixpkgs.nixlore.dev>
In-Reply-To: <525607@nixpkgs.nixlore.dev>
References: <525607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525607/commits/ed1941542184cc003fa1adb3f37f1896195f8adf
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fce010229d1..8da38f0739b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5926,7 +5926,7 @@ with pkgs;
     boost191
     ;
 
-  boost = boost189;
+  boost = boost191;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
