From: "brett" <20871604+brettinternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hum: enable structured attributes
Date: Fri, 11 Sep 2026 19:59:34 +0000
Message-ID: <562380.patch.18ceaf370140@nixpkgs.nixlore.dev>
In-Reply-To: <562380@nixpkgs.nixlore.dev>
References: <562380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562380/commits/18ceaf3701407bf1318fc43e2c2e45ea6184fe10
X-GitHub-Login: brettinternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hum/package.nix b/pkgs/by-name/hu/hum/package.nix
index 89610dbdf990..25de6254e0c8 100644
--- a/pkgs/by-name/hu/hum/package.nix
+++ b/pkgs/by-name/hu/hum/package.nix
@@ -7,6 +7,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hum";
+  __structuredAttrs = true;
   version = "0.9.1";
 
   src = fetchFromGitHub {
