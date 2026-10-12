From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depr: init at 0.1.0
Date: Mon, 12 Oct 2026 13:40:17 +0000
Message-ID: <573141.rc4248662043@nixpkgs.nixlore.dev>
In-Reply-To: <573141.patch.c7816e99e28e@nixpkgs.nixlore.dev>
References: <573141@nixpkgs.nixlore.dev> <573141.patch.c7816e99e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573141#discussion_r4248662043
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depr/package.nix b/pkgs/by-name/de/depr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-X codeberg.org/EdgeLordKirito/depr/cmd.version=${finalAttrs.version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default.
