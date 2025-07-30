From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Wed, 30 Jul 2025 10:33:28 +0000
Message-ID: <429517.rc2242209787@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2242209787
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-skip=ConfigSuite.Test_CreateTempDir_createsTempFileInWahayDirectory"
> +  ];
> +
> +  doCheck = false;
> +  doInstallCheck = true;
> +
> +  meta = src.meta // {
> +    description = "Easy-to-use, secure and decentralized conference call application ";

I’d recommend to avoid subjective language in the description and focus on factual information:

```suggestion
    description = "Decentralized encrypted conference call application";
```

I personally think that it would however be adequate to mention that it is _intended_ to be easy to use or to provide secure communication, which may be useful information. The communication being encrypted or more generally cryptographically protected is easily verifiable, whereas it actually providing security in a certain context is a more complicated matter.
