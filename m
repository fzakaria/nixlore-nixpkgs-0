From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:48:37 +0000
Message-ID: <433363.rc2275642748@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275572221@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275572221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275642748
X-GitHub-Login: SigmaSquadron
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

Yes, but if you're not invested in this software and don't actually need to use it, then you'll just end up losing motivation and abandoning it.
