From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Mon, 22 Jun 2026 11:51:42 +0000
Message-ID: <530405.rc3451958204@nixpkgs.nixlore.dev>
In-Reply-To: <530405.patch.fdbf749ab66e@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev> <530405.patch.fdbf749ab66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#discussion_r3451958204
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    multicharge
> +    numsa
> +    simple-dftd3
> +    tblite
> +    test-drive
> +    toml-f
> +  ];
> +

```suggestion
  doCheck = true;
  preCheck = ''
    export OMP_NUM_THREADS=2
  '';
```

Please enable tests for xTB. It's numerically often brittle.
