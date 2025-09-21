From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-dk: init at 6.2.0
Date: Sun, 21 Sep 2025 13:01:54 +0000
Message-ID: <444872.rc2366221139@nixpkgs.nixlore.dev>
In-Reply-To: <444872.patch.f3b50077a64a@nixpkgs.nixlore.dev>
References: <444872@nixpkgs.nixlore.dev> <444872.patch.f3b50077a64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444872#discussion_r2366221139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp -R ./Applications ./Library $out
> +    find $out -name '._embedded.provisionprofile' | xargs rm
> +  '';
> +  dontFixup = true;
> +
> +  meta = {
> +    changelog = "https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/tag/v${finalAttrs.version}";
> +    description = "Implements a virtual keyboard and virtual mouse using DriverKit on macOS.";

```suggestion
    description = "Implements a virtual keyboard and virtual mouse using DriverKit on macOS";
```
