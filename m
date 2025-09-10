From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: mention syncthing service fixes in the 25.11 release notes
Date: Wed, 10 Sep 2025 16:41:21 +0000
Message-ID: <441818.patch.d01570d088cd@nixpkgs.nixlore.dev>
In-Reply-To: <441818@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818/commits/d01570d088cdbc4c58cd83e18db5a65b495911ad
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9189ed2088c8..c703e1c307f7 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -424,6 +424,8 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
+- `services.syncthing` now includes an `apiKeyFile` option and the behavior of `overrideFolders`/`overrideDevices` has been fixed so that pre-existing folders or devices aren't re-created on startup anymore meaning any change to a folder or device done manually through the GUI or API does not get reset.
+
 - `services.xserver.desktopManager.deepin` and associated packages have been removed due to being unmaintained. See issue [#422090](https://github.com/NixOS/nixpkgs/issues/422090) for more details.
 
 - The new option [networking.ipips](#opt-networking.ipips) has been added to create IP within IP kind of tunnels (including 4in6, ip6ip6 and ipip).
