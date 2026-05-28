From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.98.2 -> 1.98.3
Date: Thu, 28 May 2026 13:59:20 +0000
Message-ID: <523197.c4564752775@nixpkgs.nixlore.dev>
In-Reply-To: <523197@nixpkgs.nixlore.dev>
References: <523197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523197#issuecomment-4564752775
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc there was a previous comment on using tailscale's fork of go to build tailscale

[i've been doing that for a good while now](https://github.com/stepbrobd/inc/blob/master/pkgs/tailscale/default.nix) but if we want to automate the process in nixpkgs that would requires ifd if we try to get the forked go's version and rev form tailscale.src [flakehashes.json](https://github.com/tailscale/tailscale/blob/main/flakehashes.json) or go.toolchain.* files

since ifd is definitely out of story, i guess the solution here is to write a update script to get those info from gh api or tailscale.src
