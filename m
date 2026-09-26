From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/51] nixos/paperclip: announce multi-instance module
Date: Sat, 26 Sep 2026 21:00:31 +0000
Message-ID: <567242.patch.ca916453bd34@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/ca916453bd346440f72d82661d0e7c9a60b41a13
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the new x86_64-linux service and its runtime credential prerequisite in the 26.11 release notes.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 7bfb43ae3aa1..b858bd0c3a0a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Paperclip](https://github.com/paperclipai/paperclip), a control plane for AI-agent companies, is available through `services.paperclip.instances` on x86_64-linux. Each enabled instance has its own service account and persistent state and can use an embedded or separately provisioned PostgreSQL database. Supply runtime credential files before enabling an instance.
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
