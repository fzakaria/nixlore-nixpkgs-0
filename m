From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Tue, 12 Aug 2025 20:09:07 +0000
Message-ID: <429463.rc2271076196@nixpkgs.nixlore.dev>
In-Reply-To: <429463.rc2266840719@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.rc2266840719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2271076196
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname}
> +    cp -r target/* $out/share/${pname}

this makes me think it will copy `target` to `$out/share/${pname}/target`
