From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/os-specific/windows/msvcSdk/default.nix
Date: Mon, 28 Jul 2025 06:37:43 +0000
Message-ID: <429005.patch.beeafcaa9578@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005/commits/beeafcaa957887840357916daf2a78e3c1363e0e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/os-specific/windows/msvcSdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
index 11eda9c8955b..f3144e9b14c4 100644
--- a/pkgs/os-specific/windows/msvcSdk/default.nix
+++ b/pkgs/os-specific/windows/msvcSdk/default.nix
@@ -119,5 +119,6 @@ else
       platforms = lib.platforms.all;
       # The arm manifest is missing critical pieces.
       broken = stdenvNoCC.hostPlatform.isAarch;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     };
   })
