From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir/erlang: deprecated top-level attributes
Date: Mon, 15 Jun 2026 15:00:05 +0000
Message-ID: <531974.rc3414459382@nixpkgs.nixlore.dev>
In-Reply-To: <531974.patch.fb7d30da81b0@nixpkgs.nixlore.dev>
References: <531974@nixpkgs.nixlore.dev> <531974.patch.fb7d30da81b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531974#discussion_r3414459382
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4617,26 +4617,10 @@ with pkgs;
> [...]
> -    erlang_28
> -    erlang_27
> -    ;
> -
> -  inherit (beam.packages.erlang_28.beamPackages)
> -    elixir_1_19
> -    ;
> +  inherit (beam27Packages) lfe;

I think that the same concerns that apply to elixir also apply to lfe, so this should also be removed from top-level.
