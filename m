From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] doc/rl-2705: mention dyalog 21.0 and the bin/dyalog change
Date: Mon, 16 Nov 2026 13:01:22 +0000
Message-ID: <589001.patch.4f80704f3747@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/4f80704f3747b34a11b8c1fb2b086725386c538b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..39fe362b3fe9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,7 +9,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `dyalog` has been updated from 20.0 to 21.0. See the [upstream release notes](https://dyalog.com/dyalog/dyalog-versions/210.htm).
+  - `bin/dyalog` now starts Dyalog's `mapl` launcher, like `/usr/bin/dyalog` in the upstream `.deb`, instead of the interpreter directly.
+    It creates and reads the user configuration in `~/.dyalog`, keeps a session log there, reads the serial number from `~/.dyalog/serial`, lets `⎕PW` follow the terminal width and handles the `-rt`, `-bg` and `-kbd` options.
+    `dyalogscript` still starts the interpreter directly.
+  - With `dotnetSupport`, the .NET bridge now uses the .NET 10 runtime, as Dyalog 21.0 requires.
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
