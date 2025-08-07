From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: Download Page
Date: Thu, 07 Aug 2025 12:53:12 +0000
Message-ID: <431726.c3164066771@nixpkgs.nixlore.dev>
In-Reply-To: <431726@nixpkgs.nixlore.dev>
References: <431726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431726#issuecomment-3164066771
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not Multi-user installation it's systemd installation, pretty sure there is a way to make multi-user installation whith more deterministic init system. Also it's mostly GNU\Linux system or Linux kernel base system.

It is multi-user in the sense that more than one user can use the nix-daemon.

> in the command line => --tls1.2 why and why not 1.3 as it is more light for network ?

`--tls1.2` will use TLS 1.2 **or greater** (see `curl(1)`). If 1.3 is available, it'll use 1.3, but it will refuse to connect if TLS 1.2 or greater is unavailable. This is for security concerns that arise from downloading a shell script from the internet.

> For me with Firefox (strict mode + yblock) the blue button are clickable but that do nothing.

That seems to be intended. The version display isn't interactive; it's just there to let you know what version you're installing.

> There is no Pros/Cons for single user section. (for comparaison )

The cons for the multi-user installation are the pros for the single-user installation, and vice-versa.

> So I install Nix package manager but how remove it ? There is no clue about it and how to be sure is it clean for ie a new single user installation ?

The installer will let you know if it encounters any environment errors. To uninstall Nix, please see the [Nix Documentation](https://nix.dev/manual/nix/2.28/installation/uninstall).

> Also but it's not seally about the documentation, why not good old fashion debian packages ? 

Is this an actual question? Do you mean the packages in Nixpkgs that are sourced from `.deb` files?
