From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksnip-bin: init at v1.10.1
Date: Tue, 09 Dec 2025 20:30:16 +0000
Message-ID: <469093.c3634152182@nixpkgs.nixlore.dev>
In-Reply-To: <469093@nixpkgs.nixlore.dev>
References: <469093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469093#issuecomment-3634152182
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not expand that with darwin support then? That would be the preferred way to package it.

I have neither the interest nor the time to figure out how their MacOS builds work and get them working in Nix. Also it looks like they embed some certs and a dev identity as part of the build, which I don't have access to.

I've seen this pattern with other packages, namely [ghostty-bin](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gh/ghostty-bin/package.nix#L92) and [vlc-bin](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/vl/vlc-bin/package.nix#L54), why isn't it acceptable here too?
