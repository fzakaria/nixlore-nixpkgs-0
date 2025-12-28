From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 17:30:29 +0000
Message-ID: <453557.rc2649828737@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649828737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Enhanced config file parser, which merges config files placed in several locations into one";
> +    homepage = "https://github.com/openSUSE/libeconf";
> +    changelog = "https://github.com/openSUSE/libeconf/blob/${finalAttrs.src.rev}/NEWS";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ grimmauld ];
> +    mainProgram = "libeconf";

```suggestion
    mainProgram = "econftool";
```
