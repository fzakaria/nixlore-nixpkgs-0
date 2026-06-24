From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 24 Jun 2026 06:25:34 +0000
Message-ID: <534821.rc3464978857@nixpkgs.nixlore.dev>
In-Reply-To: <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3464978857
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260624062534.G6hlYKCBQNeYdqSLuIwW6xCjmTHtzIrZmvBFkgq6sMg@z>

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.1.1";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Indra55";
> +    repo = "bezel";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-z//Twj5quYB9g218MwUFjRwxfwr3Vj1ip6jQaqnnRpQ=";

I do not think it is suitable to add this package to Nixpkgs _now_.

It was just created yesterday.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
