From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-niri: 1.3.0 -> 2.0.0
Date: Tue, 14 Apr 2026 11:50:34 +0000
Message-ID: <509329.rc3079200115@nixpkgs.nixlore.dev>
In-Reply-To: <509329.patch.dd407a5e58da@nixpkgs.nixlore.dev>
References: <509329@nixpkgs.nixlore.dev> <509329.patch.dd407a5e58da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509329#discussion_r3079200115
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/iio-niri.nix b/nixos/modules/services/misc/iio-niri.nix
> @@ -32,7 +32,7 @@ in
>      extraArgs = mkOption {
>        type = types.listOf types.str;
>        default = [ ];
> -      description = "Extra arguments to pass to IIO-Niri.";
> +      description = "Extra arguments to pass to IIO-Niri. Note that it is run with the subcommand `listen`, so the arguments must be arguments usable on `listen`.";

more laconic

```suggestion
      description = "Extra arguments to pass to `iio-niri listen`.";
```
