From: "kha20240826" <kha20240826@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Fri, 10 Oct 2025 14:03:25 +0000
Message-ID: <450617.c3390328326@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3390328326
X-GitHub-Login: kha20240826
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@kha20240826](https://github.com/kha20240826) is it possible you're actually on Nixpkgs unstable/master? Your first comment says you're on Nixpkgs Stable, which has [awscli2 pinned to 2.27.2](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/aw/awscli2/package.nix#L67), but your logs show `awscli2-2.30.6`.
> 
> I'm seeing this same excruciating build on the tip of unstable.

The install is set on `nixpkgs=channel:nixos-25.05` in the github action workflow :/

https://github.com/kha20240826/nix-gaction-awscli/actions/runs/18401262504/workflow#L17
