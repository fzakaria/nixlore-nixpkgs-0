From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] coqPackages.ceres-bs: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:01 +0000
Message-ID: <444273.patch.1cef0cb18d5a@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/1cef0cb18d5ad62019c03da30fe6c9cb21dc54d7
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ceres-bs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/ceres-bs/default.nix b/pkgs/development/coq-modules/ceres-bs/default.nix
index 2ed11d887508..b3ebecec0abf 100644
--- a/pkgs/development/coq-modules/ceres-bs/default.nix
+++ b/pkgs/development/coq-modules/ceres-bs/default.nix
@@ -23,7 +23,7 @@ mkCoqDerivation {
     lib.switch coq.version [
       (case (range "9.0" "9.1") "1.0.0")
     ] null;
-  release."1.0.0".sha256 = "sha256-aB/YWw4E1myIYDRlNs/dEXoI9HDKl1/lsPGMYzjyJsU=";
+  release."1.0.0".hash = "sha256-aB/YWw4E1myIYDRlNs/dEXoI9HDKl1/lsPGMYzjyJsU=";
   releaseRev = v: "v${v}";
 
   useDune = true;
