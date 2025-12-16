From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 0.31.1 -> 0.32.1
Date: Tue, 16 Dec 2025 07:44:25 +0000
Message-ID: <470048.rc2622163334@nixpkgs.nixlore.dev>
In-Reply-To: <470048.patch.9f910c549617@nixpkgs.nixlore.dev>
References: <470048@nixpkgs.nixlore.dev> <470048.patch.9f910c549617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470048#discussion_r2622163334
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
> @@ -2,29 +2,33 @@
> [...]
> -
> +  cargoHash = "sha256-XrVvhJ1lFLBA+DwWgTV34jufrcjszpbCgXpF+TUoEvo=";
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    openssl
> +    systemd
> +  ];
> +  OPENSSL_NO_VENDOR = "1";

```suggestion
  env.OPENSSL_NO_VENDOR = "1";
```
