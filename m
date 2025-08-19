From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Tue, 19 Aug 2025 01:56:24 +0000
Message-ID: <430126.rc2283871782@nixpkgs.nixlore.dev>
In-Reply-To: <430126.rc2282685707@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.rc2282685707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2283871782
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    tag = "release/v${version}";
> +    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
> +  };
> +
> +  doCheck = true;

I think this is supposed to be a string truncation, so `f"{stream.name:.8} "` instead.
