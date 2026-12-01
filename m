From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: install Nushell completion
Date: Tue, 01 Dec 2026 22:04:05 +0000
Message-ID: <596305.patch.fca9c872baac@nixpkgs.nixlore.dev>
In-Reply-To: <596305@nixpkgs.nixlore.dev>
References: <596305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596305/commits/fca9c872baacd0f9da8b5667b67ea24789a75918
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 92beed983490..c785ae2dd179 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -63,7 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd wayshot \
       --bash <($out/bin/wayshot --completions bash) \
       --fish <($out/bin/wayshot --completions fish) \
-      --zsh <($out/bin/wayshot --completions zsh)
+      --zsh <($out/bin/wayshot --completions zsh) \
+      --nushell <($out/bin/wayshot --completions nushell)
   '';
 
   passthru.updateScript = nix-update-script { };
