From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/release-notes: 25.11: Add Temporal item to new services
Date: Sun, 24 Aug 2025 13:02:00 +0000
Message-ID: <436466.patch.f20852e46ff9@nixpkgs.nixlore.dev>
In-Reply-To: <436466@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466/commits/f20852e46ff999ae9ff2f2fbeb53044ebdcf4a42
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index fb7f8196dca1..38becffc6c94 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -98,6 +98,10 @@
 
 - [KMinion](https://github.com/redpanda-data/kminion), feature-rich Prometheus exporter for Apache Kafka. Available as [services.prometheus.exporters.kafka](options.html#opt-services.prometheus.exporters.kafka).
 
+- [Temporal](https://temporal.io/), a durable execution platform that enables
+  developers to build scalable applications without sacrificing productivity or
+  reliability. Available as [services.temporal](#opt-services.temporal.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
