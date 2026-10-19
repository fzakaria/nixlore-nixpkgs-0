From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onetbb
Date: Mon, 19 Oct 2026 12:48:20 +0000
Message-ID: <575963.c6267579177@nixpkgs.nixlore.dev>
In-Reply-To: <575963@nixpkgs.nixlore.dev>
References: <575963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575963#issuecomment-6267579177
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fails with `nix build --cores 4` or `--cores 1`.
On another machine with the following `nix-info -m`:
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20261018.8ce7336`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.3) 2.35.3`
 - nixpkgs: `/nix/store/yqlqyj2bswr8fsmkgdzz5hfqprswigr4-source`

It builds successfully with `--cores 8`, `--cores 6` or `--cores 4`.
