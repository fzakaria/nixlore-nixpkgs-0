From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitex: init at 0.2.6
Date: Tue, 07 Apr 2026 01:33:13 +0000
Message-ID: <469016.rc3042446265@nixpkgs.nixlore.dev>
In-Reply-To: <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
References: <469016@nixpkgs.nixlore.dev> <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469016#discussion_r3042446265
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
> +
> +  meta = {
> +    description = "LaTeX support for Typst, CLI for Mitex";

```suggestion
    description = "LaTeX support for Typst, CLI for MiTeX";
```
