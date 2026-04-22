From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Wed, 22 Apr 2026 09:46:18 +0000
Message-ID: <504917.rc3123042168@nixpkgs.nixlore.dev>
In-Reply-To: <504917.patch.71957011e373@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev> <504917.patch.71957011e373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#discussion_r3123042168
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      Miasma is very fast and has a minimal memory footprint - you
> +      should not have to waste compute resources fending off the
> +      internet's leeches.
> +    '';
> +    homepage = "https://github.com/austin-weeks/miasma";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "miasma";
> +    maintainers = with lib.maintainers; [ yiyu ];

```suggestion
    maintainers = with lib.maintainers; [ 
      yiyu
      jackr
    ];
```
