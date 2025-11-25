From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Allow null values for publicKey and privateKeyFile
Date: Tue, 25 Nov 2025 13:22:19 +0000
Message-ID: <464064.c3575636578@nixpkgs.nixlore.dev>
In-Reply-To: <464064@nixpkgs.nixlore.dev>
References: <464064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464064#issuecomment-3575636578
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think if this module is for seeding only it should be noted somewhere, because (at least to me) it was unclear

@N4CH723HR3R, well at least for me running with strict hardening+confinement `radicle` (a software constantly exposed to the Internet) is the main motivation/added-value of having a NixOS service, and that somehow limits what can be done to seeding (with automatic fetching if you have a permissive policy).

I'm sorry for the confusion, if you'd like to have it noted with better wording or somewhere else than the description of `services.radicle.enable`, please submit a PR.
https://github.com/NixOS/nixpkgs/blob/ffc312a9c0bdc8b79f90416733a69670d8e3db02/nixos/modules/services/misc/radicle.nix#L132
