From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 08:24:16 +0000
Message-ID: <546633.rc3702368615@nixpkgs.nixlore.dev>
In-Reply-To: <546633.rc3702167069@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.rc3702167069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702368615
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    ];
> +    dxf = [
> +      ezdxf
> +    ];
> +    gerber = [
> +      pygerber
> +    ];
> +    umfpack = [

Although I don't imagine anything is going to use this for now, I think keeping it as a list (even though it's empty) won't hurt.
