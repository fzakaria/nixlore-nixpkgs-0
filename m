From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sabnzbd: fix missing dep hachoir
Date: Sun, 06 Sep 2026 02:11:15 +0000
Message-ID: <560393.patch.0d4e56df9f45@nixpkgs.nixlore.dev>
In-Reply-To: <560393@nixpkgs.nixlore.dev>
References: <560393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560393/commits/0d4e56df9f455326e3cba4091b37d0c7f474042b
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35b908558f59fe4e3254b2f334201b9ef7dfe9aa)
Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/sa/sabnzbd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 667f786d9584..87c15793ac72 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -31,6 +31,7 @@ let
       cryptography
       feedparser
       guessit
+      hachoir
       jaraco-classes
       jaraco-collections
       jaraco-context
