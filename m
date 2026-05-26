From: "Tobias Langendorf" <junglerobba@jngl.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-sessionizer: fix hash for v0.6.0 release
Date: Tue, 26 May 2026 22:20:55 +0000
Message-ID: <524609.patch.02e43b008774@nixpkgs.nixlore.dev>
In-Reply-To: <524609@nixpkgs.nixlore.dev>
References: <524609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524609/commits/02e43b0087748cdbe28638d7c7e6c163f6f107fe
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release had to be redone because of issues with outdated cargo-dist
not running macos actions on the correct runners, so now the previous
hash is no longer valid.
---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index daf97c4e2ba2..ee100a6377d7 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jrmoulton";
     repo = "tmux-sessionizer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tJ8aKajSWc62BZ8hb3u+OQtlu04z8Ala5nAK5H4Byp4=";
+    hash = "sha256-pRf381gxyf4leoEfSZKb5foVYYdVEsxuaTU27mbd46o=";
   };
 
   cargoHash = "sha256-AJqlzLr6MDFfPssSFMxslxFFuPVxoQGcuG7sZeu+8pg=";
