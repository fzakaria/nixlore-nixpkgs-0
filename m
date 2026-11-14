From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sploitscan: add tqdm
Date: Sat, 14 Nov 2026 10:01:42 +0000
Message-ID: <588052.patch.84987ad096c7@nixpkgs.nixlore.dev>
In-Reply-To: <588052@nixpkgs.nixlore.dev>
References: <588052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588052/commits/84987ad096c7e9245a811ca942de02f826eb0a3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sploitscan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/sploitscan/package.nix b/pkgs/by-name/sp/sploitscan/package.nix
index 981ff04c8234..1b5700adbaa7 100644
--- a/pkgs/by-name/sp/sploitscan/package.nix
+++ b/pkgs/by-name/sp/sploitscan/package.nix
@@ -26,6 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     jinja2
     openai
     requests
+    tqdm
   ];
 
   pythonImportsCheck = [ "sploitscan" ];
