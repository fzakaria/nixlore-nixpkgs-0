From: "foundationkitty" <foundationkitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ticktick: 8.0.11 -> 8.0.20
Date: Tue, 29 Sep 2026 21:34:06 +0000
Message-ID: <568393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568393
X-GitHub-Login: foundationkitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bump to latest proprietary client version (8.0.20)

In app notes:
- Editor Improvements
- Cleaner Writing: Hide formatting marks and focus on your content.
- Clearer Highlights: More highlight colors make key information easier to spot.
- Easier Browsing: Expand or collapse headings to navigate notes with ease.
- Quick Event and Note Creation: When adding a task, you can click "More" to select "Convert to Event" or "Convert to Note.
- Group & Sort Improvements
- Added Created Time Grouping to quickly find recently added tasks.
- Added Created Time and Modified Time Sorting to quickly find recently created and updated tasks.
- Added Sort Order to view the newest items first with Newest First.
- Added Separate Views for Mobile and Desktop: You can now customize your list view on each platform to match your workflow. Go to "More > View Options" in the top-right corner of any list to configure.
- Added Search Filters: Filter by tasks, lists, tags, and more to find what you need faster.
- New Telegram Integration: Send a message in Telegram to create a task in TickTick instantly.
- Added Quick Date Navigation: In Calendar view, set a custom shortcut to open the date picker and jump to any date instantly.
- Added Side-by-Side View Shortcut: Set a custom shortcut to show or hide tasks and calendar in a split layout.
- One-Click Code Copy: Click the copy button on any code block to copy its full content.
- Added Custom Date Format: Personalize how dates are displayed across the app (configure in Settings > Date & Time).
- In the Year View, click any date to instantly preview that day's tasks, making it easier to browse your yearly plan.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568393
base-commit: a7dd49464af2178e040f2f2b20e681ddc7ddd043
