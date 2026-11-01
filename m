From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] electron_45: reference electron_45-bin
Date: Sun, 01 Nov 2026 02:14:24 +0000
Message-ID: <581617.patch.33c902fa448d@nixpkgs.nixlore.dev>
In-Reply-To: <581617@nixpkgs.nixlore.dev>
References: <581617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581617/commits/33c902fa448dca17b1eab4de583a1bd05491ae30
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-source.electron_45 not yet available.

(cherry picked from commit 6baf05616445f8459ead5bdb22c5ba225a159bcf)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0255df88efc2..0e7a615bce30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5171,6 +5171,7 @@ with pkgs;
           src = electron-source.electron_44;
           bin = electron_44-bin;
         };
+        electron_45 = electron_45-bin;
       }
     )
     electron_38
@@ -5180,6 +5181,7 @@ with pkgs;
     electron_42
     electron_43
     electron_44
+    electron_45
     ;
   electron = electron_43;
   electron-bin = electron_43-bin;
