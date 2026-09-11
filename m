From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-json: add license
Date: Fri, 11 Sep 2026 02:50:44 +0000
Message-ID: <562098.patch.c6adacbcce30@nixpkgs.nixlore.dev>
In-Reply-To: <562098@nixpkgs.nixlore.dev>
References: <562098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562098/commits/c6adacbcce303b0175c1719ab5f7c1fd973504e9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuget-to-json/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/nuget-to-json/package.nix b/pkgs/by-name/nu/nuget-to-json/package.nix
index 7691a503dcb9..598fa6e73bff 100644
--- a/pkgs/by-name/nu/nuget-to-json/package.nix
+++ b/pkgs/by-name/nu/nuget-to-json/package.nix
@@ -35,5 +35,6 @@ replaceVarsWith {
   meta = {
     description = "Convert a nuget packages directory to a lockfile for buildDotnetModule";
     mainProgram = "nuget-to-json";
+    license = lib.licenses.mit;
   };
 }
