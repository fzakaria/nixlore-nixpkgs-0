From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kiro: 0.2.13 -> 0.2.38
Date: Tue, 09 Sep 2025 16:31:00 +0000
Message-ID: <441503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441503
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 **Kiro v0.2.38** is Here! 🚀

Thank you for your feedback and bug reports here and on GitHub — they directly help us improve Kiro. We've released a new version 0.2.38 with editor performance improvements and bug fixes. Update your IDE now to get these latest improvements!

**Performance & Reliability**

- **Code OSS v1.100.3 Upgrade**: Updated to Code OSS v1.100.3 that adds improved stability and performance improvements
- **Faster Response Times**: Optimized request handling makes interactions more efficient and improves performance
- **Improved Session Management**: Enhanced backend processing reduces interruptions and allows for longer continuous work sessions

**Enhanced User Experience**

- **Enhanced Tool Call Recovery**: When tool invocations result in repeated failures, Kiro now prompts for your intervention instead of continuing indefinitely, protecting your usage limits and preventing loops
- **Enhanced Security Patterns**: Expanded detection of dangerous shell commands with improved pattern recognition. Risky commands require manual review unless you explicitly trust them. [Learn more about security patterns](https://kiro.dev/docs/chat/terminal/#dangerous-patterns).

**Bug Fixes**

- **Git Repository Initialization**: Fixed issue that prevented Git setup for new projects without existing repositories
- **Model Selection Persistence**: Fixed chat model selection not being saved when restarting Kiro IDE

Want to know what's new in each release? We've got you covered! Check our announcements here or visit our [changelog page](https://kiro.dev/changelog/). Keep the feedback coming!

Until next time,
Happy coding!

---

Above message is the announcement from Kiro's official discord.
Although a passthru.updateScript is already defined, this PR is done manually due to the internal Code OSS version update, which is not handled by the script.
Supersedes #441490
Closes #441490

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441503
base-commit: 4e866c22ff39d6f1a9fd3d7ff8c73ade90b2d9c5
