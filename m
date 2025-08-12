From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/release-notes: add notes for zcfan module init
Date: Tue, 12 Aug 2025 23:09:11 +0000
Message-ID: <433230.patch.1e70fadcd567@nixpkgs.nixlore.dev>
In-Reply-To: <433230@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230/commits/1e70fadcd5675598ad39896f941ab09ece2768bb
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index bc1ba787d730..d15d5f0645ff 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [zcfan](https://github.com/cdown/zcfan), a zero-configuration fan daemon for ThinkPads. Available as [services.zcfan](#opt-services.zcfan.enable).
+
 - [Brave](https://brave.com), a Chromium-based web browser. Available as [programs.brave](#opt-programs.brave.enable). Note that if you were previously configuring Brave via [programs.chromium](#opt-programs.chromium.enable), you can only use one of the two modules; using `programs.brave` is recommended.
 
 - Management of `$XDG_*_HOME` environment variables from [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/). Available as [xdg.directories](#opt-xdg.directories.enable).
