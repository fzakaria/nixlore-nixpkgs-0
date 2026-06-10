From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [Backport release-26.05] deltachat-desktop: 0.49.1 -> 0.52.0; deltachat-tauri: init at 0.52.0
Date: Wed, 10 Jun 2026 07:56:08 +0000
Message-ID: <530255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530255
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports

- 1 commit - https://github.com/NixOS/nixpkgs/pull/398998
- 2 commits - https://github.com/NixOS/nixpkgs/pull/528115
- 1 commit from - https://github.com/NixOS/nixpkgs/pull/529334
- 3 commits - https://github.com/NixOS/nixpkgs/pull/529291
- 1 commit - https://github.com/NixOS/nixpkgs/pull/529593
- 1 commit - https://github.com/NixOS/nixpkgs/pull/530229

I found the commits to backport via

```
git log pkgs/by-name/de/deltachat-desktop/package.nix pkgs/by-name/de/deltachat-tauri/package.nix
```

And prs using

```
gh pr list --search "682823e9c3467a69c109410436480eb9680b25fc" --state merged --json url --jq '.[0].url'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530255
base-commit: 6327792099e50d3ef02ae6cec0b30fa9a70eab3b
