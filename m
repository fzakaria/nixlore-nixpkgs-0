From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: add release notes entry
Date: Mon, 19 Oct 2026 16:17:57 +0000
Message-ID: <576038.patch.2f5a811af063@nixpkgs.nixlore.dev>
In-Reply-To: <576038@nixpkgs.nixlore.dev>
References: <576038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576038/commits/2f5a811af063056cea83ade7fe51900fa00c437d
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds entry for the upcoming 26.11 release with its breaking changes
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index be7352ab3625..de1bee72d28d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -281,6 +281,8 @@
 
 - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
 
+- `crowdsec` module has been rewritten. Some attributes have been moved and/or removed for better maintainability including bug fixes during startup.
+
 - `gitea` has been updated to major version 28.0.0. The full changelog can be found at <https://blog.gitea.com/release-of-28.0.0/> and the most important breaking changes are:
 
   - The `services.gitea.settings.server.DOMAIN` option has been removed upstream.
