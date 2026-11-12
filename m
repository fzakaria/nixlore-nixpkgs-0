From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/rl-2611: mention nix.buildLogRetention
Date: Thu, 12 Nov 2026 21:11:17 +0000
Message-ID: <587375.patch.21d416e689e4@nixpkgs.nixlore.dev>
In-Reply-To: <587375@nixpkgs.nixlore.dev>
References: <587375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587375/commits/21d416e689e4a60c1f2c63648aad7c4c989a2f9e
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 87bc0bfc81bb..79d06bf703b8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -736,6 +736,8 @@ The above example can be migrated via the following structured code block:
 
 - `nix` now supports running in "daemonless" mode by setting `nix.daemon.enable = false`. Under this mode all store operations must go through the [local store type](https://nix.dev/manual/nix/latest/store/types/local-store), which typically requires root permissions.
 
+- `nix` build logs older than a given age can now be automatically deleted by setting the [`nix.buildLogRetention`](#opt-nix.buildLogRetention) option to a systemd time span (as described by {manpage}`systemd.time(7)`).
+
 - [Hister](https://github.com/asciimoo/hister), a web history service offering blazing fast, content-based search across visited websites. Available as [services.hister](#opt-services.hister.enable).
 
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
