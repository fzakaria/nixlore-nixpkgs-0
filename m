From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamcontroller: 2017-08-11 -> 1.2
Date: Sun, 24 Aug 2025 10:41:20 +0000
Message-ID: <436435.patch.88ef7ea793c8@nixpkgs.nixlore.dev>
In-Reply-To: <436435@nixpkgs.nixlore.dev>
References: <436435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436435/commits/88ef7ea793c81fd4d3e81bfe773aedae480264bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamcontroller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steamcontroller/package.nix b/pkgs/by-name/st/steamcontroller/package.nix
index 564b04fb4171..c952b63f15f6 100644
--- a/pkgs/by-name/st/steamcontroller/package.nix
+++ b/pkgs/by-name/st/steamcontroller/package.nix
@@ -10,7 +10,7 @@ with python3Packages;
 
 buildPythonApplication {
   pname = "steamcontroller";
-  version = "2017-08-11";
+  version = "1.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
