From: "ten-garcia" <ten-garcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opencode: add ten-garcia as maintainer
Date: Thu, 26 Nov 2026 08:40:51 +0000
Message-ID: <593494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593494
X-GitHub-Login: ten-garcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds myself as co-maintainer of `opencode`.

- `maintainers: add ten-garcia` adds the maintainer-list entry.
- `opencode: add ten-garcia as maintainer` adds the handle to `meta.maintainers`.
- `opencode-desktop` inherits this list, so no separate change is needed.

I use OpenCode daily on NixOS and want to help keep the package current, starting with the upcoming 2.4.2 bump and future releases.

Validation:

```sh
nix-instantiate --parse maintainers/maintainer-list.nix
nix-instantiate --eval -A lib.maintainers.ten-garcia
nix-instantiate --eval -A opencode.meta.maintainers
```

Metadata-only change; no package rebuild expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593494
base-commit: e1970cf92645dc6eb6d7399547b7f93868142bca
