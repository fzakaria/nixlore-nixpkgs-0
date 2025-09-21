From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docs(nixos/release-notes): add note about deepin removal
Date: Sun, 21 Sep 2025 08:38:10 +0000
Message-ID: <444902.patch.eabe0d958749@nixpkgs.nixlore.dev>
In-Reply-To: <444902@nixpkgs.nixlore.dev>
References: <444902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444902/commits/eabe0d95874941ee462669ed8d99dd349ca89a55
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a note to the release notes for 25.11 about the removal of the Deepin Desktop Environment due to being unmaintained.

See: https://github.com/NixOS/nixpkgs/issues/422090
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 84b418a5db93..8f8c4b6b6d53 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -305,6 +305,8 @@
 
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
+- `services.xserver.desktopManager.deepin` and associated packages have been removed due to being unmaintained. See issue [#422090](https://github.com/NixOS/nixpkgs/issues/422090) for more details.
+
 - The new option [networking.ipips](#opt-networking.ipips) has been added to create IP within IP kind of tunnels (including 4in6, ip6ip6 and ipip).
   With the existing [networking.sits](#opt-networking.sits) option (6in4), it is now possible to create all combinations of IPv4 and IPv6 encapsulation.
 
