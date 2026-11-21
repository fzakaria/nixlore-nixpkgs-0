From: "Marien Zwart" <marien.zwart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/rl-2611: fix formatting of opencloud entry
Date: Sat, 21 Nov 2026 08:44:21 +0000
Message-ID: <591210.patch.a276c2e25457@nixpkgs.nixlore.dev>
In-Reply-To: <591210@nixpkgs.nixlore.dev>
References: <591210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591210/commits/a276c2e25457ddf8173f3f5a0154fc245e899010
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These list items currently render as top-level entries on
https://nixos.org/manual/nixpkgs/unstable/release-notes. Add missing
spaces, as used by a few other entries that do render correctly.
---
 doc/release-notes/rl-2611.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 2bcbf50eae09..6e7ee5f81849 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -398,9 +398,9 @@
   for details.
 
 - `services.opencloud.package` now requires explicit package selection. Possibilities are `opencloud` (the previous default) and `opencloud-production` to reflect [upstream release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/).
- - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
- - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
- - Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
+  - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
+  - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
+  - Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
 
 - `makeSetupHook` now uses structured attributes and only makes substitutions based on the values of the `substitutions` argument - other derivation attributes are no longer considered.
 
