From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: add `config.{allow,block}listedLicenses` to 25.11 release notes
Date: Thu, 30 Oct 2025 16:44:06 +0000
Message-ID: <457038.patch.d47958686e4b@nixpkgs.nixlore.dev>
In-Reply-To: <457038@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038/commits/d47958686e4b48c5e6993b32e713d3a101352987
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 doc/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ddb0f3a36b34..7a8bda83c5cd 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -269,6 +269,8 @@
 
 - Added `gitConfig` and `gitConfigFile` option to the nixpkgs `config`, to allow for setting a default `gitConfigFile` for all `fetchgit` invocations.
 
+- Added options for `allowlistedLicenses` and `blocklistedLicenses` to the nixpkgs `config`. Options for `whitelistedLicenses` and `blacklistedLicenses` were also introduce to avoid changing the behavior of evaluation; these options should not be used because they deprecated and will be removed in a future release.
+
 - The `dockerTools.streamLayeredImage` builder now uses a better algorithm for generating layered docker images, such that much more sharing is possible when the number of store paths exceeds the layer limit. It gives each of the largest store paths its own layer and adds dependencies to those layers when they aren't used elsewhere.
 
 - The systemd initrd will now respect `x-systemd.wants` and `x-systemd.requires` for reliably unlocking multi-disk bcachefs volumes.
