From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: replace lvm2 binary paths
Date: Tue, 07 Oct 2025 03:05:25 +0000
Message-ID: <449150.rc2409208936@nixpkgs.nixlore.dev>
In-Reply-To: <449150.rc2407362693@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev> <449150.rc2407362693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150#discussion_r2409208936
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> @@ -135,6 +140,22 @@ stdenv.mkDerivation rec {
>        zfs = "${zfs}/bin/zfs";
>        zpool = "${zfs}/bin/zpool";
>      })
> +  ]
> +  ++ lib.optionals enableLvm2 [

Ahh, I see. I'm referring to putting it in this section: https://github.com/NixOS/nixpkgs/blob/7df7ff7d8e00218376575f0acdcc5d66741351ee/pkgs/by-name/li/libvirt/package.nix#L259-L280

I'll let the libvirt maintainers decide as it's just a nit from me.
