From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lidarr: add connor-grady as maintainer
Date: Fri, 30 Oct 2026 16:12:17 +0000
Message-ID: <581035.patch.35d32783c4e2@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/35d32783c4e22e94aac8e592f04e60f03aaee05b
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index e21ab48833c2..2e16f8cfaabf 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -168,6 +168,7 @@ buildDotnetModule {
     maintainers = with lib.maintainers; [
       ramonacat
       karaolidis
+      connor-grady
     ];
     mainProgram = "Lidarr";
     # platforms inherited from dotnet-sdk.
