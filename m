From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/61] nixos/doc: Remove bad link from 26.05 release notes
Date: Mon, 12 Oct 2026 01:06:05 +0000
Message-ID: <573038.patch.24389d98f211@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/24389d98f211c80095fe92a588d914d6efd372b3
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the option is removed, the manual fails to build because the link
is broken. The only reasonable redirect would just be to the 26.11
release notes, which would link back to here, so just remove the link.
---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7552ce53787e..fdaf8179681f 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -6,7 +6,7 @@
 
 - Stage 1 (a.k.a. initrd) is now based on systemd by default, and the old scripted implementation is deprecated and scheduled for removal in 26.11. If you run into issues migrating, you can [get help from the community](https://nixos.org/community/) or report an issue on GitHub.
 
-  You can temporarily revert to the scripted stage 1 implementation by disabling [](#opt-boot.initrd.systemd.enable), but this is discouraged.
+  You can temporarily revert to the scripted stage 1 implementation by disabling `boot.initrd.systemd.enable`, but this is discouraged.
 
   Most incompatibilities will be explained with assertions during configuration evaluation, but be aware of the following that can't be automatically detected:
 
