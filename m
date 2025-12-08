From: "not-a-cowfr" <not-a-cowfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 19:23:48 +0000
Message-ID: <467688.rc2599846117@nixpkgs.nixlore.dev>
In-Reply-To: <467688.rc2599748961@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.rc2599748961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2599846117
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installShellFiles,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +let
> +  pname = "geode-cli";
> +  binName = "geode";

ohh i see, sorry i just misunderstood (and misread) what you meant by
> I'd also probably move the geode definition from the top-level let here, but that's just a preference.

i thought you were talking about the mainProgram definition not the variable `geode` lol


i think that the definition fits better at the top level imo and thats what [other packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ri/ripgrep/package.nix#L16) do aswell
