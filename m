From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 15:44:59 +0000
Message-ID: <517800.rc3209749070@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3209749070
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -38,34 +39,23 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "signalapp";
>      repo = "Signal-Desktop";
>      tag = "v${version}";
> -    hash = "sha256-moWEqKWZgqIfhK01RUROF4Waxbn5kcmxZQ94PGai4ww=";
> +    hash = "sha256-4PmJQrpMyKb4rXepbFrFc/iO5kB9T8w+aej6mCTXt+8=";
> +    # Emoji font files will bee added in `postFetch` if `withAppleEmojis` is enabled. They

```suggestion
    # Emoji font files will be added in `postFetch` if `withAppleEmojis` is enabled. They
```
