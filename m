From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] doc: document lean default version change
Date: Sat, 17 Oct 2026 16:16:53 +0000
Message-ID: <575317.patch.309881966b43@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317/commits/309881966b43f899400f5aeead9ecf8f0f5fc401
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 910f5ced0e78..1a272dc54c01 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -117,6 +117,10 @@
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
  -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
+- `lean` now refers to Lean 4 instead of Lean 3.
+  Lean 3 remains available as `lean3`, and Lean 4 remains available as `lean4`.
+  Users who need Lean 3 should replace `lean` with `lean3` in their configurations.
+
 - `lego` has been updated to 5.x, which has a changed CLI and state layout.
   See [upstream's v4 to v5 CLI migration guide](https://go-acme.github.io/lego/migration/cli/) for details.
 
