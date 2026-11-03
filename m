From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-weather: enable structuredAttrs
Date: Tue, 03 Nov 2026 08:10:13 +0000
Message-ID: <582582.patch.2e0d1ff20796@nixpkgs.nixlore.dev>
In-Reply-To: <582582@nixpkgs.nixlore.dev>
References: <582582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582582/commits/2e0d1ff2079669cb3aca790b9143af8cf328eedd
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-weather/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
index 2510d5cc3673..6301550aa823 100644
--- a/pkgs/by-name/ni/nix-weather/package.nix
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -14,6 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-weather";
   version = "0.0.4";
 
+  __structuredAttrs = true;
+
   # fetch from GitHub and not upstream forgejo because cafkafk doesn't want to
   # pay for bandwidth
   src = fetchFromGitHub {
