From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] windows.sdk: Add windows team to meta.teams
Date: Thu, 31 Jul 2025 19:51:09 +0000
Message-ID: <429938.patch.c2a22315e283@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/c2a22315e283dc725c4f6579d99102fb045b11ec
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/msvcSdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
index f3144e9b14c4..3f7f920b0d67 100644
--- a/pkgs/os-specific/windows/msvcSdk/default.nix
+++ b/pkgs/os-specific/windows/msvcSdk/default.nix
@@ -120,5 +120,6 @@ else
       # The arm manifest is missing critical pieces.
       broken = stdenvNoCC.hostPlatform.isAarch;
       sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      teams = [ lib.teams.windows ];
     };
   })
