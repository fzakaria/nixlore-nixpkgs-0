From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2026.1115.0 -> 2026.1117.0
Date: Thu, 19 Nov 2026 10:43:29 +0000
Message-ID: <590336.patch.d8f4e148a249@nixpkgs.nixlore.dev>
In-Reply-To: <590336@nixpkgs.nixlore.dev>
References: <590336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590336/commits/d8f4e148a2491218c2e8f24b021a26ab5184b887
X-GitHub-Login: cubewhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 5db5a7f4c331..3d3edea6ea71 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,7 +23,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.1115.0";
+  version = "2026.1117.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
