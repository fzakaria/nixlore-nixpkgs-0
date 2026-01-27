From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: init at 0.1.1-beta
Date: Tue, 27 Jan 2026 11:59:03 +0000
Message-ID: <484301.rc2731671564@nixpkgs.nixlore.dev>
In-Reply-To: <484301.patch.1765226658fc@nixpkgs.nixlore.dev>
References: <484301@nixpkgs.nixlore.dev> <484301.patch.1765226658fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484301#discussion_r2731671564
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
> +    rev = finalAttrs.version;
> +    hash = "sha256-Qdj8KhEwFPbM1o7EOdqeIJAUK+TVdr33oJOD1AavDJY=";
> +  };
> +
> +  env = {
> +    DUNE_PROFILE = "release";
> +  };

```suggestion
```

packages built with `dune build -p` should already have release set

https://github.com/NixOS/nixpkgs/blob/599e5d81de3012b1bdd69f6084cdaa6aa306e967/pkgs/build-support/ocaml/dune.nix#L61

https://github.com/ocaml/dune/blob/dd4fe667262b5021f424681f4fb9547b15ccb26b/CHANGES.md?plain=1#L2419
