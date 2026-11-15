From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audiowaveform: 1.10.3 -> 1.11.1
Date: Sun, 15 Nov 2026 15:37:02 +0000
Message-ID: <588636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588636
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __audiowaveform__ from 1.10.3 to 1.11.1.

- Switch `src` from `fetchFromGitHub` (`bbc/audiowaveform`) to `fetchFromCodeberg` (`chrisn/audiowaveform`), as upstream moved there after 1.10.3.
- Update `meta.homepage` and `meta.changelog` to the Codeberg repository.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A audiowaveform`.
  - [x] Verified binary with `./result/bin/audiowaveform --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588636
base-commit: 7e6551a09a74a66fbedb1420d0a47a4ce046a791
