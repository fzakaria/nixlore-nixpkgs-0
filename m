From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/rl-2611: document dux-calendar module addition
Date: Thu, 22 Oct 2026 08:10:57 +0000
Message-ID: <577225.patch.cd9c77bb0a75@nixpkgs.nixlore.dev>
In-Reply-To: <577225@nixpkgs.nixlore.dev>
References: <577225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577225/commits/cd9c77bb0a75aad05b8dc18cbea2ab14b0c989b6
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d4ebebccdc4..a5cefa2a246e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,17 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
+
+  ```nix
+  {
+    programs.dux-calendar.enable = true;
+  }
+  ```
+
+  Dux Calendar is a standalone calendar application with background sync and reminders.
+  Enable session startup with [programs.dux-calendar.systemd.enable](#opt-programs.dux-calendar.systemd.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
