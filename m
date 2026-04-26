From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siketyan-ghr: 0.4.4 -> 0.4.5
Date: Sun, 26 Apr 2026 15:42:40 +0000
Message-ID: <513199.c4322391769@nixpkgs.nixlore.dev>
In-Reply-To: <513199@nixpkgs.nixlore.dev>
References: <513199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513199#issuecomment-4322391769
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally on `x86_64-linux` and validated:

- `nix-build -A siketyan-ghr` succeeded; both `hash` and `cargoHash` resolve cleanly.
- Upstream test suite passes (15/15).
- `postInstall` shell completion generation works (bash & fish present under `share/`).
- CLI surface unchanged from 0.4.4.

The [upstream release notes](https://github.com/siketyan/ghr/releases/tag/v0.4.5) describe this as a *"maintenance only release"* with no functionality changes, which matches what I observed. LGTM.
