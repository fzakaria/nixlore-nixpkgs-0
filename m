From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metasploit: 6.4.53 -> 6.4.106
Date: Thu, 08 Jan 2026 17:55:16 +0000
Message-ID: <478152.r3640574355@nixpkgs.nixlore.dev>
In-Reply-To: <478152@nixpkgs.nixlore.dev>
References: <478152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478152#pullrequestreview-3640574355
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the metasploit-framework package from version 6.4.53 to 6.4.106, addressing issue #428657. The update includes a major Rails framework upgrade (7.0.x to 7.2.x) and numerous dependency updates.

Key changes:
- Updates metasploit-framework version and dependencies
- Improves the update script to use platform-specific gem resolution
- Adds patches to disable bootsnap caching and remove strict ActionView version checks

### Reviewed changes

Copilot reviewed 4 out of 5 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/tools/security/metasploit/default.nix | Version bump to 6.4.106, new postPatch section for bootsnap and ActionView fixes, added maintainer |
| pkgs/tools/security/metasploit/update.sh | Changed gem installation command to use BUNDLE_FORCE_RUBY_PLATFORM for platform-specific builds |
| pkgs/tools/security/metasploit/Gemfile | Updated version reference to 6.4.106 and added explicit mini_portile2 dependency |
| pkgs/tools/security/metasploit/Gemfile.lock | Updated all dependency versions including Rails 7.0->7.2 upgrade and bundler 2.5->2.7 |
| pkgs/tools/security/metasploit/gemset.nix | Regenerated with all updated gem versions and checksums |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
