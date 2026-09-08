From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Tue, 08 Sep 2026 19:46:00 +0000
Message-ID: <559923.rc3961630440@nixpkgs.nixlore.dev>
In-Reply-To: <559923.rc3958765887@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.rc3958765887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r3961630440
X-GitHub-Login: eljamm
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

> But in this specific case, `meta.position` is correct due to how it is implemented:

Thanks. I wasn't aware of this.
