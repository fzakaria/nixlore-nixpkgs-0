From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc/rl-2611: mention perses 0.55.0 breaking changes
Date: Wed, 21 Oct 2026 14:42:19 +0000
Message-ID: <576872.patch.cc9b0d62a61a@nixpkgs.nixlore.dev>
In-Reply-To: <576872@nixpkgs.nixlore.dev>
References: <576872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576872/commits/cc9b0d62a61ad4aa3de7784627043f5b077254ae
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 722d369338ec..cefe4fa3a6fd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -195,6 +195,8 @@
   Apache-2.0 license of the source code and may not be redistributed; see the
   [upstream NOTICE](https://github.com/music-assistant/server/blob/5456607e50f70fe7b5d9446d6909121c8487f952/NOTICE).
 
+- `perses` has been updated to 0.55.0, which fixes several critical security vulnerabilities and contains many breaking changes that affect [`services.perses`](#opt-services.perses.enable). Read the [upstream upgrade guide](https://perses.dev/perses/docs/upgrade/v0.55.0/) before upgrading.
+
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
