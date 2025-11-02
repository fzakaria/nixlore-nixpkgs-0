From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Sun, 02 Nov 2025 17:51:11 +0000
Message-ID: <452229.rc2484928820@nixpkgs.nixlore.dev>
In-Reply-To: <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r2484928820
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  unpackPhase = ''
> +    tar -xf $src "kobweb-${version}"
> +    mv "kobweb-${version}" source
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +

```suggestion

  strictDeps = true;

```

Nice to have, enforces correctness for `buildInputs`/`nativeBuildInputs`
