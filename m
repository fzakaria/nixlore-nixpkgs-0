From: "m7medVision" <m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lazycommit: init at 1.4.0
Date: Fri, 30 Jan 2026 15:32:20 +0000
Message-ID: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change

New package: `lazycommit` - [brief description of what lazycommit does and why it's useful]

### Things done

- [x] Built a runtime test using `nix-build -A lazycommit`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

#### Testing

- [x] Tested using sandboxing ([nix.conf](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) `sandbox = true`)
- [x] Built on platform(s):
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485372
base-commit: 4a2e02b5951a71446ca7cae808c8da098d9c9106
