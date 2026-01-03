From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sat, 03 Jan 2026 10:59:37 +0000
Message-ID: <475836.rc2658861863@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2658861863
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -253,4 +256,61 @@ in
> [...]
> +          };
> +        in
> +        {
> +          LoadCredential = optionalStr;
> +          LoadCredentialEncrypted = optionalStr;
> +          SetCredential = optionalStr;
> +          SetCredentialEncrypted = optionalStr;
> +          ImportCredential = optionalStr;

I also considered naming these as `load`, `loadEncrypted`, `set`, `setEncrypted`, and `import`. Happy to discuss pros and cons, but thought it was reasonable to be clear here that we're just directly surfacing a systemd feature/setting.
