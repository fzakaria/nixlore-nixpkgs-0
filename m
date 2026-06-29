From: "joka63" <joka63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-remote-desktop: Cannot enable remote login as gnome-remote-desktop-configuration service does not have pkenv in PATH
Date: Mon, 29 Jun 2026 08:41:53 +0000
Message-ID: <535360.c4830558297@nixpkgs.nixlore.dev>
In-Reply-To: <535360@nixpkgs.nixlore.dev>
References: <535360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535360#issuecomment-4830558297
X-GitHub-Login: joka63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem on my machine:

$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.3494.714a5f8c4ead`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/crc4rhl4npa1x8fybw8dy8kdwdqj0m64-nixos-26.05/nixos`
