From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zed-editor-fhs: fix Codex CLI library dependencies
Date: Mon, 16 Mar 2026 10:44:25 +0000
Message-ID: <500369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500369
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use the Codex CLI currently fails.

Looking at the logs in the console, we can see that the agent's binary is missing `libcap.so.2` and `libz.so.1`.

I never know what to choose between `libz` and `zlib` so I choose `zlib` here but I might be wrong.

With this patch, the agent launch correctly.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

@GaetanLepage @niklaskorz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500369
base-commit: 3e22df284ad2b0a4a61a937e75490c5141ecf40f
