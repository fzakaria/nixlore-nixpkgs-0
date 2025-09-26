From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add release note
Date: Fri, 26 Sep 2025 09:58:48 +0000
Message-ID: <446295.patch.ac4dbaefad26@nixpkgs.nixlore.dev>
In-Reply-To: <446295@nixpkgs.nixlore.dev>
References: <446295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446295/commits/ac4dbaefad263f18e61e7e93cd59f63e99322487
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a3189ee14a9e..ccedf402a66e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -246,6 +246,8 @@
 
 - `buildPythonPackage` and `buildPythonApplication` now default to `nix-update-script` as their default `updateScript`. This should improve automated updates, since nix-update is better maintained than the in-tree update script and has more robust fetcher support.
 
+- `switch-to-configuration-ng`: Added support for the `X-IgnoreStartFailure` systemd unit option. When set to `true` in the `[Unit]` section, unit start failures will not cause the overall configuration switch to fail. This is useful for units that are optional or may fail to start under certain conditions but should not indicate the system failed to switch to the new configuration.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
