From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Thu, 02 Apr 2026 20:59:55 +0000
Message-ID: <505779.rc3030352336@nixpkgs.nixlore.dev>
In-Reply-To: <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev> <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#discussion_r3030352336
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -1125,6 +1160,46 @@ in
> [...]
> +        unpackPhase
> +        nativeBuildInputs
> +        ;
> +      hash = "sha256-Yxcerq4Wil1nrEzHoEmsTAj4VnUmrwRlA3WO2b72yOc=";
> +    };
> +    nativeBuildInputs = [
> +      cargo
> +      rustc

Same as [previous comment](https://github.com/NixOS/nixpkgs/pull/505779/changes#r3030318525).

```suggestion
```
