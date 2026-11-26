From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/nogon: fix manual build by renaming 26.11 release note
Date: Thu, 26 Nov 2026 13:22:56 +0000
Message-ID: <593627.patch.0fe9f86cf13e@nixpkgs.nixlore.dev>
In-Reply-To: <593627@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627/commits/0fe9f86cf13e2c87e46dc8cb8f02d901a12eb545
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..01912c261b16 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -823,7 +823,7 @@ The above example can be migrated via the following structured code block:
 
 - `nix` build logs older than a given age can now be automatically deleted by setting the [`nix.buildLogRetention`](#opt-nix.buildLogRetention) option to a systemd time span (as described by {manpage}`systemd.time(7)`).
 
-- [Hister](https://github.com/asciimoo/hister), a web history service offering blazing fast, content-based search across visited websites. Available as [services.hister](#opt-services.hister.enable).
+- [Nogon](https://github.com/asciimoo/nogon), (Previously known as Hister) a web history service offering blazing fast, content-based search across visited websites. Available as [services.nogon](#opt-services.nogon.enable).
 
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
   If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
