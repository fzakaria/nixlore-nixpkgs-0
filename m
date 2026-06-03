From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] changedetection-io options - Update Playwright driver URL and image source
Date: Wed, 03 Jun 2026 22:19:33 +0000
Message-ID: <527758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527758
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 1st change - Docker Image:
The old image states its deprecated and to be replaced in favor of the "chromium" image
source of info: https://hub.docker.com/r/browserless/chrome
` NOTE: This is the old v1 of Browserless. We would recommend using version 2 instead.`

### 2nd change - playwright URL:
To me it looks like "--disable-web-security" is not a valid option anymore.
Well at least I get better results removing that option.

## Things done

- [x] overwrote (lib.mkForce) those options in my setup, works pretty well. But I did not overlay my options with this change. AFAIK options can't be overlayed do they?

Template

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

### Package Maintainers
@MikaelFangel @thanegill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527758
base-commit: 6e6fc34ecd4caa21981bce4410eef4265ad216cb
