From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.crowdsec: Cannot enable local api
Date: Mon, 10 Nov 2025 10:58:19 +0000
Message-ID: <459224.c3510864340@nixpkgs.nixlore.dev>
In-Reply-To: <459224@nixpkgs.nixlore.dev>
References: <459224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459224#issuecomment-3510864340
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the [code](https://github.com/NixOS/nixpkgs/blob/50a3ecb498b77600e7140c6601752b3abda66539/nixos/modules/services/security/crowdsec.nix#L597) at line 597 seems to be missing a [
>
> it should likely be
>
> if [ ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then

I just saw that it's already fixed in my PR: https://github.com/NixOS/nixpkgs/pull/446307
