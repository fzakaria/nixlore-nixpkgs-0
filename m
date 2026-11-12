From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/webhook: add release notes for breaking changes
Date: Thu, 12 Nov 2026 19:57:10 +0000
Message-ID: <587339.patch.0582715676ea@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/0582715676ea13389df2bed1f7fc0307e1741398
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..4af4d7e94ec5 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -17,7 +17,8 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
-
+- `services.webhook` is now socket activated and only only listens on localhost by default.
+  There is also the new option `services.webhook.harden.enable` that will sytemd harden the service.
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - [](#opt-services.mealie.settings) has a proper type now:
