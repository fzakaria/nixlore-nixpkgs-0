From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 08:58:19 +0000
Message-ID: <497465.rc3008454409@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3008454409
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +    nodejs
> +    python3Minimal
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
```

This also is not needed as it defaults to `meta.mainProgram`.
