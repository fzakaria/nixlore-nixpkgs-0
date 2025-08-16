From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projclean: init at 0.8.0
Date: Sat, 16 Aug 2025 10:25:47 +0000
Message-ID: <434163.rc2280348576@nixpkgs.nixlore.dev>
In-Reply-To: <434163.patch.02b7b8270fed@nixpkgs.nixlore.dev>
References: <434163@nixpkgs.nixlore.dev> <434163.patch.02b7b8270fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434163#discussion_r2280348576
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projclean/package.nix b/pkgs/by-name/pr/projclean/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-EScezOsfiirg8YbhteFxuVTodeup8tUzZdcrWveJxWE=";
> +  };
> +
> +  cargoHash = "sha256-9atTgWg1iYCeXsRLLMOR87CbpIezD3ozMMOgumRNKAg=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```

I'm pretty sure `--version` is the default
