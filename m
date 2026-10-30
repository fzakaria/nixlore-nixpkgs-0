From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lidarr: run Update tests instead of Test.Common
Date: Fri, 30 Oct 2026 16:12:24 +0000
Message-ID: <581035.patch.109b7972f002@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/109b7972f002858a047eac09f5a2adbb8cbc6bdd
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index db5d29b01087..9f50425fd1c6 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -77,7 +77,7 @@ buildDotnetModule (finalAttrs: {
     "src/NzbDrone.Host.Test/Lidarr.Host.Test.csproj"
     "src/NzbDrone.Libraries.Test/Lidarr.Libraries.Test.csproj"
     "src/NzbDrone.Mono.Test/Lidarr.Mono.Test.csproj"
-    "src/NzbDrone.Test.Common/Lidarr.Test.Common.csproj"
+    "src/NzbDrone.Update.Test/Lidarr.Update.Test.csproj"
   ];
 
   # https://github.com/NixOS/nixpkgs/pull/491217
