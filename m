From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nushell (mac)
Date: Sun, 01 Feb 2026 16:34:51 +0000
Message-ID: <485915.c3831345657@nixpkgs.nixlore.dev>
In-Reply-To: <485915@nixpkgs.nixlore.dev>
References: <485915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485915#issuecomment-3831345657
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify I'm seeing the same error on my setup as well using unstable (26.05)

nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.2) 2.33.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`
