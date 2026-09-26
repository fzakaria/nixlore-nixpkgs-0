From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/51] nixos/paperclip: move release note away from merge hotspot
Date: Sat, 26 Sep 2026 21:01:10 +0000
Message-ID: <567242.patch.b806b67a4629@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/b806b67a46292defa90f92405d6631185734e319
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the existing module announcement between established list entries so it merges with the newly added OpenBao-agent announcement. The package, module, VM and lockfile bytes are unchanged.
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b858bd0c3a0a..f4d7b714fed4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,8 +24,6 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- [Paperclip](https://github.com/paperclipai/paperclip), a control plane for AI-agent companies, is available through `services.paperclip.instances` on x86_64-linux. Each enabled instance has its own service account and persistent state and can use an embedded or separately provisioned PostgreSQL database. Supply runtime credential files before enabling an instance.
-
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
@@ -64,6 +62,8 @@
 
 - [Grist](https://www.getgrist.com/), a powerful spreadsheet alternative. Available as [services.grist](#opt-services.grist.enable).
 
+- [Paperclip](https://github.com/paperclipai/paperclip), a control plane for AI-agent companies, is available through `services.paperclip.instances` on x86_64-linux. Each enabled instance has its own service account and persistent state and can use an embedded or separately provisioned PostgreSQL database. Supply runtime credential files before enabling an instance.
+
 - [Pumpkin](https://pumpkinmc.org/), a Minecraft server implementation written entirely in Rust, focused on performance and configurability. Available as [services.pumpkin](#opt-services.pumpkin.enable).
 
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
