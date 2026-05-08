From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: indicate breaking changes in release notes
Date: Fri, 08 May 2026 22:28:39 +0000
Message-ID: <518202.patch.151a49ee832b@nixpkgs.nixlore.dev>
In-Reply-To: <518202@nixpkgs.nixlore.dev>
References: <518202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518202/commits/151a49ee832b0b0bf51283060f0e8cf48a799266
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index eca0f9b880d6..a36985c5c1c6 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -351,6 +351,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `services.esphome` no longer uses `DynamicUser`. The service now runs as a static `esphome` system user. systemd handles the migration from `/var/lib/private/esphome` automatically, but users with [impermanence](https://github.com/nix-community/impermanence) setups should ensure `/var/lib/esphome` is persisted.
 
+- `flameshot` now uses `xdg-desktop-portal` for screenshotting. This is a breaking change for users on window managers without portal support with Screenshot capabilities, as well as if the `xdg.portal` configuration is not set up correctly. See https://github.com/flameshot-org/flameshot/releases/tag/v14.0.rc1 and https://wiki.nixos.org/wiki/Flameshot.
+
 ## Other Notable Changes {#sec-release-26.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
