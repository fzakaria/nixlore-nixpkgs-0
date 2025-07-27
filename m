From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Sun, 27 Jul 2025 00:18:48 +0000
Message-ID: <426919.c3123613145@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3123613145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried `pkgsCross.ppc64-elfv1.systemdMinimal`
> 
> `systemdMinimal` doesn't enable `withLibBPF`, so it won't actually test what the patch is doing.

Yeah, this was more of a  "I don't even get past systemdMinimal".
> 
> > it fails with ncurses and kexec-tools…
> 
> You can give this branch a try if you want, but I haven't checked if there are any cross-specific issues anywhere: https://github.com/OPNA2608/nixpkgs/tree/wip/ppc64-elfv1.
> 
> Fixes for these packages are submitted to Nixpkgs in #427495 and #422007 respectively. You can find some more submitted ones by searching `is:open is:pr author:OPNA2608 powerpc64`. I think there should be enough submitted already that you're able to build up to `systemd` if you apply the PRs locally, and maybe cherry-pick some things that already landed in staging.

I'll try to chery-pick things together later, thanks!
