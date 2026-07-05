From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/temporal: Add release note with link to upstream docs on upgrading
Date: Sun, 05 Jul 2026 11:10:12 +0000
Message-ID: <538644.patch.f0c33ef3a650@nixpkgs.nixlore.dev>
In-Reply-To: <538644@nixpkgs.nixlore.dev>
References: <538644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538644/commits/f0c33ef3a6505211e7a6b9f167797010f3f35ae3
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b53a82215604..ba4015401212 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -99,6 +99,9 @@
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
+- `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
+  notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
+
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
