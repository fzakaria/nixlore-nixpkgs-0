From: "efficacy38" <efficacy38@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] nixos/doc: announce services.kopia in release notes
Date: Fri, 27 Feb 2026 16:46:33 +0000
Message-ID: <494870.patch.0ce2f11e1a86@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/0ce2f11e1a86376ccf941f118519e6c8f5d2b95a
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fafd7c8af491..cda2922ab8b2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -92,6 +92,8 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+- [Kopia](https://kopia.io/), a fast, secure backup tool with deduplication, encryption, and compression. Includes both the WebUI/Server as well as manual systemd-timers for snapshots. Available as [services.kopia](#opt-services.kopia.backups).
+
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
