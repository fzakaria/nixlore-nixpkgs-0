From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] doc/rl-2611: document Dux Labs migration
Date: Wed, 21 Oct 2026 14:49:20 +0000
Message-ID: <576876.patch.59c79133621e@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/59c79133621eb607c1ecd4796be550a251d9f9ad
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 333747d6a40d..da38abac7969 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -156,6 +156,16 @@
 
 - `sqlitestudio` has been renamed to `letos` to reflect upstream changes. See [Letos: Name rebranding](https://github.com/pawelsalawa/letos/issues/5441) for more information.
 
+- The Dank Linux suite has been renamed to [Dux Labs](https://duxlabs.dev) and updated to v2.0.0. The packages have been renamed to match upstream:
+  - `dms-shell` to `dux-shell`
+  - `dms-greeter` to `dux-greeter`
+  - `dankcalendar` to `dux-calendar`
+  - `dsearch` to `dux-search`
+  - `dgop` to `dux-gop`
+
+  The old package names remain available as deprecated aliases, executable names are unchanged.
+  Dux Shell now uses `dms` instead of `DankMaterialShell` for its XDG configuration, state, and cache directories.
+
 - `zerofs` has been updated from `1.x` to `2.x` which is a breaking change. Volumes created by earlier releases are refused at open with a clear error. There is no migration tool; older volumes remain readable and writable by the release that created them.
 
 - `keycloak.plugins.keycloak-metrics-spi` has been removed. Keycloak exposes Prometheus metrics natively on its management interface; enable them with the `metrics-enabled` setting (and `event-metrics-user-enabled` for login and event counters). See [Gaining insights with metrics](https://www.keycloak.org/observability/configuration-metrics).
