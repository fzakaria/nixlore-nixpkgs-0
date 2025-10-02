From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] version-cli: init at 0.1.0
Date: Thu, 02 Oct 2025 13:32:33 +0000
Message-ID: <447980.rc2398863976@nixpkgs.nixlore.dev>
In-Reply-To: <447980.patch.37eac107349d@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev> <447980.patch.37eac107349d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980#discussion_r2398863976
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installManPage man/version.1
> +  '';
> +
> +  meta = {
> +    description = "Multi-source semantic version management tool ";

```suggestion
    description = "Multi-source semantic version management tool";
```
