From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharpier: 1.2.0 -> 1.2.1
Date: Mon, 17 Nov 2025 09:39:24 +0000
Message-ID: <462531.patch.33dd21740f34@nixpkgs.nixlore.dev>
In-Reply-To: <462531@nixpkgs.nixlore.dev>
References: <462531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462531/commits/33dd21740f34aa7006427ad068d4bc69d8b3b558
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index cf8cd87587a3..45ce102800a9 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -2,10 +2,10 @@
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "1.2.0";
+  version = "1.2.1";
   executables = "csharpier";
 
-  nugetHash = "sha256-YEIUoh6af8DIAN6hh+3H5XbTbdJwe+f7TPXdZxWNgck=";
+  nugetHash = "sha256-JJS/jlUM2GRYKPzsIbAnRM8Jhr8/Mr6Nlmjtq9TMBuc=";
 
   meta = with lib; {
     description = "Opinionated code formatter for C#";
