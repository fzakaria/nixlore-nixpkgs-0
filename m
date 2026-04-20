From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Mon, 20 Apr 2026 06:23:59 +0000
Message-ID: <504118.rc3108648944@nixpkgs.nixlore.dev>
In-Reply-To: <504118.rc3037099832@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.rc3037099832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3108648944
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    packaging
> +    pandas
> +    pysam
> +    requests
> +    scipy
> +  ];
> +
> +  propagateBuildInputs = [ phylophlan ];

With this, after the build it still complains that

```
> Checking runtime dependencies for metaphlan-4.2.4-py3-none-any.whl
>   - phylophlan not installed
```
