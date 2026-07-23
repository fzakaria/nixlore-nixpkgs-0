From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 23 Jul 2026 06:56:28 +0000
Message-ID: <544393.rc3636136493@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3636136493
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +      example = [
> +        "tailscale0"
> +        "wg0"
> +      ];
> +      description = ''
> +        Network interfaces on which to open the Moonlight/GameStream ports.
> +        The ports are not opened when this list is empty.
> +      '';

Probably worth quoting and linking the upstream readme here:

```suggestion
      Moonshine is not designed for use on public networks. Do not expose Moonshine ports directly to the internet. See https://github.com/hgaiser/moonshine#security
      '';
```
