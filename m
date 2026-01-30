From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] volatility3: 2.26.2 -> 2.27.0
Date: Fri, 30 Jan 2026 19:58:53 +0000
Message-ID: <485451.patch.d512519afe50@nixpkgs.nixlore.dev>
In-Reply-To: <485451@nixpkgs.nixlore.dev>
References: <485451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485451/commits/d512519afe503c9adcecd26449695e3ccf974793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/volatilityfoundation/volatility3/compare/v2.26.2...v2.27.0

Changelog: https://github.com/volatilityfoundation/volatility3/releases/tag/v2.27.0
---
 pkgs/by-name/vo/volatility3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index eed8f8d6f479..ecf9af3f95a1 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "volatility3";
-  version = "2.26.2";
+  version = "2.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "volatilityfoundation";
     repo = "volatility3";
     tag = "v${version}";
-    hash = "sha256-B7S66/HpXuMOXvKzrnQCskbDQ0kjwBXN85VLr90w+c4=";
+    hash = "sha256-TtkLxzZq7tmLDpCl1UpOqdCWM7t+dgiUmQMsIg3vUGs=";
   };
 
   build-system = with python3.pkgs; [
