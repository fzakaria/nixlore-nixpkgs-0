From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] stats: add iedame to maintainers
Date: Tue, 07 Oct 2025 16:54:48 +0000
Message-ID: <449567.patch.44d61f414e7e@nixpkgs.nixlore.dev>
In-Reply-To: <449567@nixpkgs.nixlore.dev>
References: <449567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449567/commits/44d61f414e7ea8ff0297cf893489533a1e972752
X-GitHub-Login: stuct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c57cc63690fdc3354404be61c396d51f47b334f)
---
 pkgs/by-name/st/stats/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index d7a7e400bdfb..3d5f7e311e18 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -37,6 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       FlameFlag
       emilytrau
+      iedame
     ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
