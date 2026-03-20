From: "JakeHPark" <JakeHPark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] moz-idb-edit: init at unstable-2025-10-13
Date: Fri, 20 Mar 2026 20:56:55 +0000
Message-ID: <501762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moz-idb-edit is an IndexedDB reader for Firefox and other MozTK applications. For instance, it allows reading Firefox extension settings in `~/.config/mozilla/firefox/<profile>/storage/default/<extension>/idb/<db>.sqlite`. This is particularly useful for figuring out extension settings for Home Manager's Firefox module, so I figured this might be useful for others as well, but if it's too niche, feel free to ignore this.

## Things done
- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501762
base-commit: 91ceb77b9e7818ef31a82d5234f666f299a26aba
