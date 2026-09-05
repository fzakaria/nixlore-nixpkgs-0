From: "Jacka10086" <Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mac80211-hwsim-mgmt: init at unstable-2017-02-28
Date: Sat, 05 Sep 2026 02:43:28 +0000
Message-ID: <560091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560091
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First-time introduction of `mac80211-hwsim-mgmt`, the management tool for the `mac80211_hwsim` kernel module (create/delete radios, set per-radio properties via netlink genl). It is a dependency of Mininet-WiFi setups used for wireless SDN experiments.

Upstream: https://github.com/patgrosse/mac80211_hwsim_mgmt (MIT, no releases/tags, so a pinned `unstable` revision).

###### Things done

- Added `pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix` (by-name layout).
- Verified with `nix-build -A mac80211-hwsim-mgmt` on x86_64-linux; the resulting `hwsim_mgmt` binary runs and prints usage.

- Built on platform(s)
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (not run yet; package has no dependents)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560091
base-commit: ee0cccd07bd7a4a6dc85e6163919de3df3fa659e
