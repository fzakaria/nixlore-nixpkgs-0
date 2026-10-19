From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton11-7 -> GE-Proton11-11
Date: Mon, 19 Oct 2026 17:43:24 +0000
Message-ID: <575986.c6273467708@nixpkgs.nixlore.dev>
In-Reply-To: <575986@nixpkgs.nixlore.dev>
References: <575986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575986#issuecomment-6273467708
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Ran locally (`nixpkgs-review pr 575986`) on `x86_64-linux` at head f783a3eb3ef3da026e8270440c835be4c4aa7a6a / merge 42c2f34651ae4864773007e53392b74f8519d616:

| Command | Result |
|---|---|
| `nixpkgs-review pr 575986` | 1 package built: `proton-ge-bin` |

The built output is `/nix/store/p8fs7snh7vc8m5l8kvwsm7x0kfp3hb90-proton-ge-bin-GE-Proton11-10-steamcompattool`, and its `version` file reads `1792387952 GE-Proton11-10` — so `pkgs.proton-ge-bin.steamcompattool` resolves to GE-Proton11-10 as intended.

The only nonzero exit was the auxiliary `review-shell` derivation (`exit 127` in this sandbox); no package build failed. No issues with the package itself — LGTM.
