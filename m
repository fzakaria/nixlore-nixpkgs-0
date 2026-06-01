From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Mon, 01 Jun 2026 20:17:01 +0000
Message-ID: <525261.rc3336895538@nixpkgs.nixlore.dev>
In-Reply-To: <525261.patch.451f9f558e8a@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev> <525261.patch.451f9f558e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#discussion_r3336895538
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "A command line tool for datetime arithmetic, parsing, formatting and more. Replaces biff.";

```suggestion
    description = "Command line tool for datetime arithmetic, parsing, formatting and more";
```

https://github.com/NixOS/nixpkgs/blob/9c7ae0edfc94474e5dbe25949392c8a5161db363/pkgs/README.md?plain=1#L488-L494
