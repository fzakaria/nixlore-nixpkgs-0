From: "shobu13" <shobu13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] timr-tui: add module option programs.timr-tui
Date: Fri, 05 Dec 2025 09:33:44 +0000
Message-ID: <468045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468045
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this module add a programs.timr-tui option to enable the program, adding it to the environment.systemPackages, an option can be enable to activate the sound feature, building the package with the needed feature flag, providing an option to set a sound file and wrapping the resulting binary to avoid repetition of the option flag for the end user

##### Reviewed points

- [x] module path fits the guidelines
- [ ] module tests, if any, succeed on ARCHITECTURE
- [ ] module tests, if any, are added to package `passthru.tests`
- [x] options have appropriate types
- [ ] options have default
- [ ] options have example
- [x] options have descriptions
- [x] No unneeded package is added to `environment.systemPackages`
- [x] `meta.maintainers` is set
- [ ] module documentation is declared in `meta.doc`

##### Possible improvements

##### Comments

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468045
base-commit: de605a27aed34a0702b2ecad36df60824750a476
