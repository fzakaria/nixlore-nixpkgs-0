From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.09 -> 595.44.16
Date: Wed, 05 Aug 2026 19:56:11 +0000
Message-ID: <549218.rc3723596659@nixpkgs.nixlore.dev>
In-Reply-To: <549218.rc3722873572@nixpkgs.nixlore.dev>
References: <549218@nixpkgs.nixlore.dev> <549218.rc3722873572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549218#discussion_r3723596659
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -100,14 +100,19 @@ rec {
> [...]
> -    openSha256 = "sha256-QboSiRWRZWseFg7GN/a4vZVQGGBF1UJlC9MyAxUxyF4=";
> +    sha256_64bit = "sha256-ge5CDyDbZR1UO82yOin1SLjxn2RLNGwFJh8Q5Hho7zA=";
> +    sha256_aarch64 = "sha256-ZklZmLNkJxyH78bZ3TZOrxer8LIQ0OB68r6UpXie3cs=";
> +    openSha256 = "sha256-EUyRRqebVqR/DhX7UNZFF/n2BkDen/PvTPvOhvCLJ0o=";
>      settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
>      persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
> -    url = "https://developer.nvidia.com/downloads/vulkan-beta-${lib.concatStrings (lib.splitVersion version)}-linux";
> +    url =

I guess not, since anyone trying to use an older version will have had to copy the original url to their own configuration.

But builds older than `595.44.11` are not hosted on this mirror
