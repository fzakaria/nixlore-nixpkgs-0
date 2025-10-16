From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushellPlugins.highlight: add aciceri to maintainers
Date: Thu, 16 Oct 2025 10:00:57 +0000
Message-ID: <452535.patch.b1961c4d7223@nixpkgs.nixlore.dev>
In-Reply-To: <452535@nixpkgs.nixlore.dev>
References: <452535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452535/commits/b1961c4d7223dc37f79ba976947255696b16aa21
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/highlight.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
index 9c166c97a772..33aaea83ec75 100644
--- a/pkgs/shells/nushell/plugins/highlight.nix
+++ b/pkgs/shells/nushell/plugins/highlight.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nu_plugin_highlight";
     homepage = "https://github.com/cptpiepmatz/nu-plugin-highlight";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mgttlinger ];
     broken = true;
+    maintainers = with lib.maintainers; [ aciceri mgttlinger ];
   };
 })
