From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-python-libraries: add license
Date: Fri, 11 Sep 2026 05:10:23 +0000
Message-ID: <562143.patch.57e6fb3f6485@nixpkgs.nixlore.dev>
In-Reply-To: <562143@nixpkgs.nixlore.dev>
References: <562143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562143/commits/57e6fb3f6485738152541929989c9686d8b6ba66
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/update-python-libraries/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/update-python-libraries/package.nix b/pkgs/by-name/up/update-python-libraries/package.nix
index 0bf7b9b697ee..4371e86aa28e 100644
--- a/pkgs/by-name/up/update-python-libraries/package.nix
+++ b/pkgs/by-name/up/update-python-libraries/package.nix
@@ -18,6 +18,8 @@ runCommand "update-python-libraries"
         ]
       ))
     ];
+
+    meta.license = lib.licenses.mit;
   }
   ''
     cp ${./update-python-libraries.py} $out
