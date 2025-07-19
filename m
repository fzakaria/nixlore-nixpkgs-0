From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Sat, 19 Jul 2025 23:13:21 +0000
Message-ID: <426765.c3092622760@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3092622760
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you might be able to temporarily workaround it by calling calamares with `NIXPKGS_ALLOW_INSECURE=1` (not sure if envvars get passed through the entire chain: calamares -> nixos-install -> nixos-rebuild -> nix-build but it's worth a shot). Then it'll work for the first generation and you can set the option later.
