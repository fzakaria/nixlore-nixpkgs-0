From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] satochip-utils: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:55 +0000
Message-ID: <564651.patch.542518242666@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/5425182426666f98be9ae2d92ecfec215c1e20de
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
index cc39e83dbca8..b8bd8515e52b 100644
--- a/pkgs/by-name/sa/satochip-utils/package.nix
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -12,8 +12,6 @@ python3Packages.buildPythonApplication rec {
   version = "0.4.2";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "Toporin";
     repo = "Satochip-Utils";
