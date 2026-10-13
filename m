From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "podman, docker: use systemdLibs with compression support"
Date: Tue, 13 Oct 2026 07:42:58 +0000
Message-ID: <573367.rc4255982033@nixpkgs.nixlore.dev>
In-Reply-To: <573367.rc4255314346@nixpkgs.nixlore.dev>
References: <573367@nixpkgs.nixlore.dev> <573367.rc4255314346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573367#discussion_r4255982033
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -11,6 +11,7 @@
>    libapparmor,
>    libseccomp,
>    libselinux,
> +  # TODO: investigate why changing from `systemd` to `systemdMinimal` breaks `podman logs`

Ah, no. I'll push a commit to remove it!
