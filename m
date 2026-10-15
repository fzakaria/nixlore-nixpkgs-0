From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Thu, 15 Oct 2026 18:56:45 +0000
Message-ID: <574160.c6199915260@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6199915260
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius are you Lix folks thinking of doing this change for 26.11? Because if not I am thinking of removing support for `nix-copy-closure` for the next release, and I would like to hold of this change with it if possible.

Nope, this is for 27.05 probably. No hurry here. But we did recommend `ssh-ng://` and deprecated `ssh://` in 26.05, FWIW.
