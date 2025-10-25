From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun: running a package with `bunx` throws error
Date: Sat, 25 Oct 2025 08:56:24 +0000
Message-ID: <437415.c3446299247@nixpkgs.nixlore.dev>
In-Reply-To: <437415@nixpkgs.nixlore.dev>
References: <437415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437415#issuecomment-3446299247
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS:
- system: `"x86_64-linux"`
- host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixos-23.05"`
- nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

I think for this bug to appear, it is essential to not have `nodejs` installed. Because installing `nodejs` solves the issue.
