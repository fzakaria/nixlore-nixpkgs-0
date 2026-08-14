From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Fri, 14 Aug 2026 14:52:29 +0000
Message-ID: <521460.rc3784772938@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3381477262@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3381477262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3784772938
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    flac
> +    libxslt
> +    stdenv.cc.cc.lib
> +  ]
> +  ++ electron_42.buildInputs;
> +
> +  postPatch = ''
> +    [ ... ]

As it was months ago I can't remember exactly what it was for at the time, other than that it was related to something I was testing? I'm not sure but it has been removed.
