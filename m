From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Tue, 08 Sep 2026 14:18:35 +0000
Message-ID: <559923.rc3958867121@nixpkgs.nixlore.dev>
In-Reply-To: <559923.rc3958765887@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.rc3958765887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r3958867121
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/charrua/server.nix b/pkgs/development/ocaml-modules/charrua/server.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [
> +    alcotest
> +    cstruct-unix
> +  ];
> +
> +  meta = charrua.meta // {
> +    description = "DHCP server library";
> +  };

Is there an tracking issue for this?

Also is https://github.com/NixOS/nixpkgs/blob/7d2334836dbddf978af7a92d12624b290d473302/pkgs/by-name/no/nordvpn/cli.nix#L3 the proper fix?
