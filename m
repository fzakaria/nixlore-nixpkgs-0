From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyoming-piper: 2.0.0 -> 2.1.2
Date: Fri, 12 Dec 2025 10:54:51 +0000
Message-ID: <459162.rc2613795102@nixpkgs.nixlore.dev>
In-Reply-To: <459162.patch.332b1f231992@nixpkgs.nixlore.dev>
References: <459162@nixpkgs.nixlore.dev> <459162.patch.332b1f231992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459162#discussion_r2613795102
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
> @@ -168,8 +178,9 @@ in
>                  "--noise-w-scale"
>                  options.noiseWidth
>                ]
> -              ++ lib.optionals options.streaming [
> -                "--streaming"
> +              ++ lib.optionals options.zerconf.enable [

```suggestion
              ++ lib.optionals options.zeroconf.enable [
```
