From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] rl: Mention recommended Ceph vulnerability key rotation
Date: Sun, 06 Sep 2026 15:19:08 +0000
Message-ID: <560576.patch.23fb8b42d467@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576/commits/23fb8b42d4677d3dc849e7f80e4d2516f5cad084
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 51c0a4e2ccb7..e5ee3715fb7c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -184,6 +184,10 @@
   To prevent loading the `early-default` library,
   set `inhibit-early-default-init` in `early-init.el`.
 
+- Ceph has a vulnerability in old generated CephX keys.
+  The project recommends to rotate old keys.
+  This is a manual process, see https://ceph.io/en/news/blog/2026/v20-2-4-v19-2-6-combo-released
+
 - `services.ceph` enabled the generation of Ceph log files at `/var/log/ceph/`.
   They were missing before because Ceph omitted logs when this directory was missing.
   Ceph logs can grow large, so you may want to configure rotation of these logs.
