From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: add GraysonTinker as maintainer
Date: Tue, 13 Oct 2026 18:35:20 +0000
Message-ID: <573711.patch.cc86dd351f78@nixpkgs.nixlore.dev>
In-Reply-To: <573711@nixpkgs.nixlore.dev>
References: <573711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573711/commits/cc86dd351f7860476cccdaac527a10fd0f8b28e4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index b5825ed35439..a4e14288fbde 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1257,5 +1257,8 @@ in
     ))
   ];
 
-  meta.buildDocsInSandbox = false;
+  meta = {
+    buildDocsInSandbox = false;
+    maintainers = with lib.maintainers; [ graysontinker ];
+  };
 }
