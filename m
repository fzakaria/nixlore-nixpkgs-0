From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanmem: modernize, adopt
Date: Thu, 09 Oct 2025 09:41:59 +0000
Message-ID: <450226.rc2416176857@nixpkgs.nixlore.dev>
In-Reply-To: <450226.patch.c810d459f2e8@nixpkgs.nixlore.dev>
References: <450226@nixpkgs.nixlore.dev> <450226.patch.c810d459f2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450226#discussion_r2416176857
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scanmem/package.nix b/pkgs/by-name/sc/scanmem/package.nix
> @@ -55,11 +55,11 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://github.com/scanmem/scanmem";
>      description = "Memory scanner for finding and poking addresses in executing processes";
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> -    license = licenses.gpl3;
> +    maintainers = with lib.maintainers; [ iedame ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

According to the file headers.
