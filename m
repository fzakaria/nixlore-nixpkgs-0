From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Mon, 08 Sep 2025 08:20:15 +0000
Message-ID: <440950.rc2329498799@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.a3b4bdbb8481@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.a3b4bdbb8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2329498799
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  buildInputs = [
> +    libinput
> +    openssl
> +    udev
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace justfile \

Our current contributing guidelines encourage you to also explain why you used `substituteInPlace`:

>   - If any (especially opinionated) patch or `substituteInPlace` is applied, document why.
