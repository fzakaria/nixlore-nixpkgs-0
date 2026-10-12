From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for virtualization and container tools
Date: Mon, 12 Oct 2026 10:46:08 +0000
Message-ID: <569814.rc4247142710@nixpkgs.nixlore.dev>
In-Reply-To: <569814.rc4246906182@nixpkgs.nixlore.dev>
References: <569814@nixpkgs.nixlore.dev> <569814.rc4246906182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569814#discussion_r4247142710
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -12,7 +12,7 @@
>    libseccomp,
>    libselinux,
>    # TODO: investigate why changing from `systemd` to `systemdMinimal` breaks `podman logs`
> -  systemd,
> +  systemdLibs,

I think this is the same issue with missing compression support that affected packages like alloy and fluent-bit. It's already fixed on staging, I'll put up a temporary fix for master today.
