From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 22:14:31 +0000
Message-ID: <574536.rc4299836390@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299836390
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +        EOF
> +        exit 1
> +      '';
> +    };
> +
> +  withMeta = lib.addMetaAttrs {
> +    mainProgram = "command-not-found";
> +    hydraPlatforms = [ ];


```suggestion
    mainProgram = "command-not-found";
    hydraPlatforms = [ ];
```

This is probably a good opportunity to set more `meta` attributes.

Some are mandatory for packages as per https://github.com/NixOS/nixpkgs/blob/9f608b0e006171ff05687500092eae756a25b515/pkgs/README.md#meta-attributes and https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes.
