From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protoc-gen-connect-go: major version bump release note
Date: Fri, 09 Oct 2026 08:58:55 +0000
Message-ID: <572060.patch.67ab04ebeeec@nixpkgs.nixlore.dev>
In-Reply-To: <572060@nixpkgs.nixlore.dev>
References: <572060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572060/commits/67ab04ebeeec0c0e4d5e760b1aea179c5fbf31d5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 9ecb6f82c950..0960f711bc08 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -78,6 +78,8 @@
 
 - `xray` The `allowInsecure` option is no longer supported.
 
+- `protoc-gen-connect-go` has been updated from `1.21.0` to a new major version `2.0.0`. See its [migration guide](https://github.com/connectrpc/connect-go/blob/main/docs/v2-migration.md) and [release notes](https://github.com/connectrpc/connect-go/releases/tag/v2.0.0) for details. This release comes with a migration utility, separately packaged as `connect-go-v2-migrate`. The prior `1.21.0` version has been retained as `protoc-gen-connect-go_1` to support a gradual migration.
+
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
  -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
