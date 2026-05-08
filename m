From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 16:46:06 +0000
Message-ID: <517991.rc3210061794@nixpkgs.nixlore.dev>
In-Reply-To: <517991.rc3209728227@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.rc3209728227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3210061794
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -340,6 +375,16 @@ in
> [...]
> +        default = [ ];
> +        internal = true;
> +        description = ''
> +          Pools that need to be imported in initrd for tzpfms key unlock.
> +          Set by boot.initrd.tzpfms module.
> +        '';
> +      };
> +

That question is too open-ended for my judgement. The ability to list independently/separately isn’t a bad idea, but I honestly don’t really know.
