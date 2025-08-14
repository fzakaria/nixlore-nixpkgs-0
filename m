From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:47:10 +0000
Message-ID: <433363.rc2275639969@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275572221@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275572221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275639969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GIScience";
> +    repo = pname;
> +    rev = "${version}";
> +    # FIXME: I didn't realize how to get the sha256 hash for the source
> +    sha256 = null;

> You can feed them the hashes manually, but this isn't doing anyone any favours. This isn't being merged into Nixpkgs if we aren't sure that the maintainer of this package can actually maintain it.

I agree with you.  Would it help if I'm added as an additional maintainer of this package?
