From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 14:24:05 +0000
Message-ID: <429102.rc2236710216@nixpkgs.nixlore.dev>
In-Reply-To: <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev> <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102#discussion_r2236710216
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    nixosModules.journald-notify-nu = import "${placeholder "out"}/share/nixos/modules/journald-notify-nu.nix";
> +  };
> +
> +  meta = {
> +    description = "A nushell package for converting systemd journal entries to desktop notifications";

```suggestion
    description = "Nushell package for converting systemd journal entries to desktop notifications";
```
