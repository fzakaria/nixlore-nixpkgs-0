From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hylafax: Refine descriptions for Hylafax options
Date: Tue, 06 Oct 2026 00:02:33 +0000
Message-ID: <565913.rc4190133733@nixpkgs.nixlore.dev>
In-Reply-To: <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
References: <565913@nixpkgs.nixlore.dev> <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565913#discussion_r4190133733
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -199,23 +199,22 @@ in
> [...]
> +        The {file}`hosts.hfaxd` file entry in the spooling area
>          will be symlinked to the location given here.
> -        This file must exist and be
> -        readable only by the `uucp` user.
> +        This file must exist and be readable only by the `uucp` user.
>          See {manpage}`hosts.hfaxd(5)` for details.
> -        This configuration permits access for all users:
> +        Example shown below permits access for all users.

```suggestion
        The example shown below permits access for all users.
```
