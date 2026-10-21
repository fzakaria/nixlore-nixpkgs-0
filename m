From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2611: document dux-files module addition
Date: Wed, 21 Oct 2026 07:32:17 +0000
Message-ID: <576721.patch.308c01597583@nixpkgs.nixlore.dev>
In-Reply-To: <576721@nixpkgs.nixlore.dev>
References: <576721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576721/commits/308c0159758311ecb5d378933f1293c71f4d86d0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ace676c87312..195ce0ff4695 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -35,6 +35,18 @@
   Dux Calendar is a standalone calendar application with background sync and reminders.
   Enable session startup with [programs.dux-calendar.systemd.enable](#opt-programs.dux-calendar.systemd.enable).
 
+- Enable [Dux Files](#opt-programs.dux-files.enable):
+
+  ```nix
+  {
+    programs.dux-files.enable = true;
+  }
+  ```
+
+  Dux Files is a standalone file manager for Wayland.
+  Enable session startup with [programs.dux-files.systemd.enable](#opt-programs.dux-files.systemd.enable).
+  Register its file-chooser portal with [programs.dux-files.portal.enable](#opt-programs.dux-files.portal.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
