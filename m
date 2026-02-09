From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qobuz-player: init at 0.7.1
Date: Mon, 09 Feb 2026 12:41:42 +0000
Message-ID: <488148.rc2782426392@nixpkgs.nixlore.dev>
In-Reply-To: <488148.patch.f50542642ea2@nixpkgs.nixlore.dev>
References: <488148@nixpkgs.nixlore.dev> <488148.patch.f50542642ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488148#discussion_r2782426392
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qobuz-player/package.nix b/pkgs/by-name/qo/qobuz-player/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    alsa-lib
> +    openssl
> +  ];
> +

add:
```
nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;
```
please https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
