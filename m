From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-rs: init at 0.1.7
Date: Tue, 28 Jul 2026 11:59:14 +0000
Message-ID: <426063.rc3665295591@nixpkgs.nixlore.dev>
In-Reply-To: <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev> <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063#discussion_r3665295591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch-rs/package.nix b/pkgs/by-name/fa/fastfetch-rs/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default.
