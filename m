From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pizauth: add manpage
Date: Mon, 03 Nov 2025 15:54:08 +0000
Message-ID: <458140.patch.cc2fca607c6b@nixpkgs.nixlore.dev>
In-Reply-To: <458140@nixpkgs.nixlore.dev>
References: <458140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458140/commits/cc2fca607c6bd91ca2fe6c11654ed23247bddb42
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pizauth/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 82863c702180..9d8ab68b89bd 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd pizauth \
       --bash share/bash/completion.bash \
       --fish share/fish/pizauth.fish
+
+    installManPage pizauth.1 pizauth.conf.5
   '';
 
   passthru.updateScript = nix-update-script { };
