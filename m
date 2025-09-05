From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltalake: 0.25.5 -> 1.1.2
Date: Fri, 05 Sep 2025 14:30:11 +0000
Message-ID: <440208.rc2325263769@nixpkgs.nixlore.dev>
In-Reply-To: <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
References: <440208@nixpkgs.nixlore.dev> <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440208#discussion_r2325263769
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -15,29 +16,29 @@
> [...]
>  
>    env.OPENSSL_NO_VENDOR = 1;
>  
>    dependencies = [
> -    pyarrow
> -    pyarrow-hotfix
> +    arro3-core
>    ];

delta-rs also has deprecated in dependencies https://github.com/delta-io/delta-rs/blob/main/python/pyproject.toml#L20. Should we have it here also?
```suggestion
    arro3-core
    deprecated
  ];
```
