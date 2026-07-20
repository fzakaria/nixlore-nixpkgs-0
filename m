From: "bobberb" <bobberb@half-done.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: add release note for services.imapgoose
Date: Mon, 20 Jul 2026 01:42:14 +0000
Message-ID: <543668.patch.40d8ac8de362@nixpkgs.nixlore.dev>
In-Reply-To: <543668@nixpkgs.nixlore.dev>
References: <543668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543668/commits/40d8ac8de362a872ada221bc9c43bc0a68207f01
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d626c7d7b85d..8104f2958151 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -70,6 +70,8 @@
 
 - [Pumpkin](https://pumpkinmc.org/), a Minecraft server implementation written entirely in Rust, focused on performance and configurability. Available as [services.pumpkin](#opt-services.pumpkin.enable).
 
+- [ImapGoose](https://git.sr.ht/~whynothugo/ImapGoose), a daemon that keeps local Maildir directories synchronised with IMAP servers. Available as [services.imapgoose.instances.\<name\>](options.html#opt-services.imapgoose.instances), which runs one daemon per configured user, each synchronising that user's IMAP accounts under its own OS user.
+
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
 
 - [Aurral](https://aurral.org), a Lidarr companion for self-hosted music discovery. Available as [services.aurral](#opt-services.aurral.enable).
