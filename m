From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-dk: init at 6.2.0
Date: Sun, 21 Sep 2025 13:02:56 +0000
Message-ID: <444872.rc2366221612@nixpkgs.nixlore.dev>
In-Reply-To: <444872.patch.f3b50077a64a@nixpkgs.nixlore.dev>
References: <444872@nixpkgs.nixlore.dev> <444872.patch.f3b50077a64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444872#discussion_r2366221612
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "Karabiner-DriverKit-VirtualHIDDevice";
> +  version = "6.2.0";
> +  src = fetchurl {
> +    url = "https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/download/v${finalAttrs.version}/Karabiner-DriverKit-VirtualHIDDevice-${finalAttrs.version}.pkg";
> +
> +    sha256 = "sha256-noxGI58HSBYSQeQkRIV5ASJOXIL1tYoXMd9McL8HNqg=";

```suggestion
    hash = "sha256-noxGI58HSBYSQeQkRIV5ASJOXIL1tYoXMd9McL8HNqg=";
```
