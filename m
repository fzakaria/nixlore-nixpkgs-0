From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: fix version, modernize
Date: Tue, 25 Aug 2026 13:41:01 +0000
Message-ID: <555577.rc3853562634@nixpkgs.nixlore.dev>
In-Reply-To: <555577.patch.4393fc9f34d1@nixpkgs.nixlore.dev>
References: <555577@nixpkgs.nixlore.dev> <555577.patch.4393fc9f34d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555577#discussion_r3853562634
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpm/package.nix b/pkgs/by-name/gp/gpm/package.nix
> @@ -16,19 +16,18 @@
> [...]
> -    sha256 = "0ndn6dwc87slvyqp2cnbb02a6hkjwb6zjhs6viysykv06hq7ihy6";
> +    hash = "sha256-xsN4MDRgT6993EZD+c3ickKjBFjLMnGx31QfxHgztlk=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
> -  '';
> -

I tried switching this to `--replace-fail` and it was failing, so I figured removing it would be safe.
