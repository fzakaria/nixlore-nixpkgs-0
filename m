From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Wed, 11 Nov 2026 23:49:23 +0000
Message-ID: <574536.rc4544513656@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4544513656
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    You can try using the hydra release tarballs instead.
> +    ***
> +    EOF
> +    exit 1
> +  '';
> +
> +  meta = {
> +    description = "Show package for missing commands in shell.";


```suggestion
    description = "Show package for missing commands in shell";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
