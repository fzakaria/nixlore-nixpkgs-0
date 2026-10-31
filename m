From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-autosuggestions: add starryreverie to maintainer list, modernize
Date: Sat, 31 Oct 2026 20:04:50 +0000
Message-ID: <577295.rc4433124392@nixpkgs.nixlore.dev>
In-Reply-To: <577295.patch.c3261cf39779@nixpkgs.nixlore.dev>
References: <577295@nixpkgs.nixlore.dev> <577295.patch.c3261cf39779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577295#discussion_r4433124392
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-autosuggestions/package.nix b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
> @@ -33,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/zsh-users/zsh-autosuggestions";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.unix;
> -    maintainers = [ lib.maintainers.loskutov ];
> +    maintainers = [
> +      lib.maintainers.loskutov
> +      lib.maintainers.starryreverie
> +    ];

nit:

```suggestion
    maintainers = with lib.maintainers; [
      loskutov
      starryreverie
    ];
```
