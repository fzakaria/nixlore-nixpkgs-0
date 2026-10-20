From: "yannhodiesne" <yannhodiesne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4_7
Date: Tue, 20 Oct 2026 18:53:07 +0000
Message-ID: <575473.c6298672936@nixpkgs.nixlore.dev>
In-Reply-To: <575473@nixpkgs.nixlore.dev>
References: <575473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575473#issuecomment-6298672936
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pr1ncess-z if your flake (or channel) references `github:NixOS/nixpkgs/nixos-unstable`, it waits for Hydra to finish building all packages before bumping to the newest versions, so this fix is not there yet

if you don't mind having to build some packages on your host instead of relying on the cache, you can switch to `github:NixOS/nixpkgs/nixos-unstable-small`; it is updated more often and already contains this fix

more about the available channels: https://wiki.nixos.org/wiki/Channel_branches
