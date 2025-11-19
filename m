From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dediprog-sf100: Set mainProgram attribute to `dpcmd`
Date: Wed, 19 Nov 2025 08:10:52 +0000
Message-ID: <463118.patch.8b3261dcd8cc@nixpkgs.nixlore.dev>
In-Reply-To: <463118@nixpkgs.nixlore.dev>
References: <463118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463118/commits/8b3261dcd8cc903000c7a03905ef53189807324d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/de/dediprog-sf100/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index 188fabb21f11..05c3d2a373ac 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
       thillux
       felixsinger
     ];
+    mainProgram = "dpcmd";
   };
 })
