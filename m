From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.wile: init at 0-unstable-2025-03-27
Date: Sat, 15 Aug 2026 13:09:16 +0000
Message-ID: <552974.patch.015a79dd3bce@nixpkgs.nixlore.dev>
In-Reply-To: <552974@nixpkgs.nixlore.dev>
References: <552974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552974/commits/015a79dd3bce12dcf103b634563c82216d60f7fc
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/wile/package.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
index c08d8a3196d4..e73aee837098 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
@@ -15,6 +15,8 @@ melpaBuild {
     hash = "sha256-dLyOvijabSMFuOJiWGbMhAZiKXpppUWi5nKS7Q9ry+I=";
   };
 
+  files = "(\"*.el\" (:exclude \"bile.el\"))";
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
