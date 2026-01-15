From: "zstg" <o0vckutt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.opencode: init at 0.0.1
Date: Thu, 15 Jan 2026 07:07:00 +0000
Message-ID: <480269.patch.c112a745f599@nixpkgs.nixlore.dev>
In-Reply-To: <480269@nixpkgs.nixlore.dev>
References: <480269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480269/commits/c112a745f599493396c763f46f6e2b6025f7dd4e
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/opencode/package.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
index 40ed1952c9c4..44fe9e163c1c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
@@ -23,7 +23,7 @@ emacsPackages.melpaBuild (finalAttrs: {
     plz-event-source
   ];
 
-  meta =  {
+  meta = {
     description = "Emacs integration for OpenCode AI tooling";
     maintainers = with lib.maintainers; [ zstg ];
     license = lib.licenses.gpl3;
