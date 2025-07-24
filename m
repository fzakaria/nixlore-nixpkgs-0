From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Thu, 24 Jul 2025 15:52:07 +0000
Message-ID: <426765.c3113993816@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3113993816
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you might be able to temporarily workaround it by calling calamares with `NIXPKGS_ALLOW_INSECURE=1` (not sure if envvars get passed through the entire chain: calamares -> nixos-install -> nixos-rebuild -> nix-build but it's worth a shot). Then it'll work for the first generation and you can set the option later.

Unfortunately, this would have been the simplest solution, but it didn't work. I'm currently working on it now, trying to use what I learned from @nullcubee's PR to get a first-install to work. If I come up with a working solution, I'll report back.
