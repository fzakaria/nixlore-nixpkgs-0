From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README.md: use SVG for nixos-white, as done with nixos
Date: Wed, 06 Aug 2025 18:03:10 +0000
Message-ID: <431522.patch.881c79b65d60@nixpkgs.nixlore.dev>
In-Reply-To: <431522@nixpkgs.nixlore.dev>
References: <431522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431522/commits/881c79b65d608dc09cf0a629e36f176b9ad6c8bc
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `nixos-white.png` is used, while the colored variant has already been switched to SVG. This commit updates the white logo to use the SVG version for consistency.
---
 README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/README.md b/README.md
index 2dc77027781e..9d4067b43e91 100644
--- a/README.md
+++ b/README.md
@@ -2,7 +2,7 @@
   <a href="https://nixos.org">
     <picture>
       <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos.svg">
-      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png">
+      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.svg">
       <img src="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos.svg" width="500px" alt="NixOS logo">
     </picture>
   </a>
