From: "Marien Zwart" <marien.zwart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/rl-2611: fix formatting of `gotosocial` entry
Date: Sat, 21 Nov 2026 08:44:20 +0000
Message-ID: <591210.patch.de3b6aa8455b@nixpkgs.nixlore.dev>
In-Reply-To: <591210@nixpkgs.nixlore.dev>
References: <591210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591210/commits/de3b6aa8455b46c0d7634172772535edeca36784
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "manual database maintenance steps" this links to are for
`gotosocial`, not Postgres in general, but they render as a top-level
item on https://nixos.org/manual/nixpkgs/unstable/release-notes.
---
 doc/release-notes/rl-2611.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 413730c46548..2bcbf50eae09 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -157,7 +157,7 @@
 - `xray` The `allowInsecure` option is no longer supported.
 
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
- -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
+  -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
 - `lean` now refers to Lean 4 instead of Lean 3.
   Lean 3 is unmaintained and has been removed from Nixpkgs.
