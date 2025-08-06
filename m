From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Wed, 06 Aug 2025 18:52:07 +0000
Message-ID: <429133.rc2258006032@nixpkgs.nixlore.dev>
In-Reply-To: <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2258006032
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  version = "3.1.1";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/kawa/kawa-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-jJpQzWsQAVTJAb0ZCzrNL7g1PzNiLEos6Po5Kn8J4Bk=";
> +  };
> +
> +  outputs = [ "out" ];

```suggestion
```

Not necessary to specify `outputs`
