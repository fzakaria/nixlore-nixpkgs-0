From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: link to fstab(5) for common fsType values
Date: Mon, 13 Apr 2026 23:58:20 +0000
Message-ID: <509776.patch.8f1993adfaf0@nixpkgs.nixlore.dev>
In-Reply-To: <509776@nixpkgs.nixlore.dev>
References: <509776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509776/commits/8f1993adfaf096a579cc654694ac7a9825a91808
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index e7c7d13e1c0a..17a5bb5cb010 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -155,7 +155,7 @@
 
 - The packages `iw` and `wirelesstools` (`iwconfig`, `iwlist`, etc.) are no longer installed implicitly if wireless networking has been enabled.
 
-- The `fileSystems.<name>.fsType` option no longer has a default value and must be specified by the user. The value `"auto"` still works as before, though its use is generally discouraged.
+- The `fileSystems.<name>.fsType` option no longer has a default value and must be specified by the user. The value `"auto"` still works as before, though its use is generally discouraged. See [fstab(5)](https://man7.org/linux/man-pages/man5/fstab.5.html) for common values.
 
 - `services.uptime` has been removed because the package it relies on does not exist anymore in nixpkgs.
 
