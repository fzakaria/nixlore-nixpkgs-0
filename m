From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: regenerate component-packages.nix
Date: Mon, 16 Feb 2026 17:18:05 +0000
Message-ID: <491098.patch.bc2be29de416@nixpkgs.nixlore.dev>
In-Reply-To: <491098@nixpkgs.nixlore.dev>
References: <491098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491098/commits/bc2be29de416f284280583c452688694fcf4345e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves missing viaggiatreno_ha dependency for the viaggiatreno
integration.
---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index de8714897649..7d4680b7b588 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6639,7 +6639,8 @@
       ];
     "viaggiatreno" =
       ps: with ps; [
-      ]; # missing inputs: viaggiatreno_ha
+        viaggiatreno-ha
+      ];
     "vicare" =
       ps: with ps; [
         pyvicare
