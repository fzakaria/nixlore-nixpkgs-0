From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Sun, 12 Apr 2026 16:30:49 +0000
Message-ID: <435781.rc3069734110@nixpkgs.nixlore.dev>
In-Reply-To: <435781.rc3066235972@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev> <435781.rc3066235972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#discussion_r3069734110
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -149,6 +149,10 @@ The first steps to all these are the same:
>      `NIXOS_LUSTRATE`:
>      :::
>  
> +    ::: {.warning}
> +    The lustrate process will not work if the [](#opt-boot.initrd.systemd.enable) option is set to `true`, which is now the default. Setting this to `false` is deprecated and scheduled for removal in NixOS 26.11, along with `NIXOS_LUSTRATE`. Other installation methods, such as the one outlined above, or installing from [kexec](#sec-booting-via-kexec), are recommended instead.

That is also what I mean.
