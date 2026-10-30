From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 12:22:14 +0000
Message-ID: <580925.rc4423546044@nixpkgs.nixlore.dev>
In-Reply-To: <580925.patch.97bc730ccfae@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev> <580925.patch.97bc730ccfae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#discussion_r4423546044
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +          wayland
> +        ]
> +      }
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";

Nits: `versionCheckProgramArg = "--version"` is the `versionCheckHook` default.
