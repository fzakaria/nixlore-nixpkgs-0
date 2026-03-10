From: "rupurt" <rupurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sift-rs: add package for rupurt/sift
Date: Tue, 10 Mar 2026 15:50:26 +0000
Message-ID: <498569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498569
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

- Add `pkgs/by-name/si/sift-rs/package.nix` for https://github.com/rupurt/sift.
- Add new maintainer `rupurt` to `maintainers/maintainer-list.nix`.

## Testing

- `nix-build -A sift-rs --no-out-link`
- `nix-build lib/tests/maintainers.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498569
base-commit: d981af9288b47831a839fd7da65bae2e5a033773
