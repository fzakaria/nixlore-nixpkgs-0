From: "NelsonVides" <NelsonVides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Wed, 08 Jul 2026 10:55:24 +0000
Message-ID: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560
X-GitHub-Login: NelsonVides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #538371 to `release-26.05`.

Cherry-picked `f76955e3860838cf1eb99e556b561e454e84efff` (`-x`). The only change to `immich-machine-learning` in the original PR — removing the `fix_tests_with_openvino_ep` patch — is a no-op here since `release-26.05` never carried that patch, so the resulting tree matches master's post-merge state for `immich`, `immich-cli`, and the NixOS test.

release notes:
- https://github.com/immich-app/immich/releases/tag/v3.0.0
- https://github.com/immich-app/immich/releases/tag/v3.0.1

### Verification

- `immich`, `immich-cli`, `immich-machine-learning` all evaluate to `3.0.1` and instantiate for `x86_64-linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539560
base-commit: 04d62efee5a69032d711850fd080e8d3b92a47e3
