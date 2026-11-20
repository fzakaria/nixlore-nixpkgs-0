From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2026.1115.0 -> 2026.1117.0
Date: Fri, 20 Nov 2026 18:21:46 +0000
Message-ID: <590948.patch.9ddc62643483@nixpkgs.nixlore.dev>
In-Reply-To: <590948@nixpkgs.nixlore.dev>
References: <590948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590948/commits/9ddc626434833b0b8d471645e97ad4cbb9575aae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8f4e148a2491218c2e8f24b021a26ab5184b887)
---
 pkgs/by-name/os/osu-lazer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 527aa9efd49c..47291f8e97f9 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,7 +23,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.1115.0";
+  version = "2026.1117.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
