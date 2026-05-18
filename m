From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Mon, 18 May 2026 23:19:00 +0000
Message-ID: <519849.rc3262736841@nixpkgs.nixlore.dev>
In-Reply-To: <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev> <519849.patch.9eabe4215e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#discussion_r3262736841
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +      geoarrow-rust-core
> +      geoarrow-rust-io
> +    ];
> +
> +    # Tests are in python/tests
> +    preCheck = ''
> +      cd python
> +    '';

```suggestion
     pytestFlags = [ "python" ];
```

Should do the trick and more self explanatory?
