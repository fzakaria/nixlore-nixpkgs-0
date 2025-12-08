From: "not-a-cowfr" <not-a-cowfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 18:38:27 +0000
Message-ID: <467688.rc2599727319@nixpkgs.nixlore.dev>
In-Reply-To: <467688.rc2599673295@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.rc2599673295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2599727319
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  # nushell completions are awaiting https://github.com/geode-sdk/cli/pull/127
> +  postFixup = ''

yeah makes sense, i ripped the emulatorAvailable piece from the ripgrep package source because  used it as a reference when making this and tbh i have no clue what it does, even after looking it up and reading up on it, but yeah i guess i missed where they added `stdenv.hostPlatform.emulatorAvailable buildPackages` so ill do that
