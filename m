From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ethercat: add myself as maintainer, fix license, add kernel modules
Date: Wed, 20 May 2026 19:32:31 +0000
Message-ID: <522126.rc3276635531@nixpkgs.nixlore.dev>
In-Reply-To: <522126.patch.af49b2a0b013@nixpkgs.nixlore.dev>
References: <522126@nixpkgs.nixlore.dev> <522126.patch.af49b2a0b013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522126#discussion_r3276635531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel-module.nix b/pkgs/by-name/et/ethercat/kernel-module.nix
> @@ -0,0 +1,79 @@
> [...]
> +    # Including unsupported and ancient versions here just
> +    # in case some unfortunate soul needs such a kernel since
> +    # this industry has severe issues with legacy stuff.
> +    "3.10"
> +    "3.12"
> +    "3.14"
> +    "3.16"
> +    "4.4"

```suggestion
```
Using such a kernel with NixOS is probably impossible without patching.
