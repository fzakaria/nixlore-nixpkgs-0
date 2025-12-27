From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qbt_go: init at v2.2.0
Date: Sat, 27 Dec 2025 17:55:08 +0000
Message-ID: <474398.rc2649252967@nixpkgs.nixlore.dev>
In-Reply-To: <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev> <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398#discussion_r2649252967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbt_go/package.nix b/pkgs/by-name/qb/qbt_go/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installShellCompletion --cmd qbt_go \
> +      --bash <($out/bin/qbt_go completion bash) \
> +      --zsh <($out/bin/qbt_go completion zsh) \
> +      --fish <($out/bin/qbt_go completion fish)
> +  '';
> +
> +  meta = {
> +    description = "A cli to manage qBittorrent. Add torrents, categories, tags, reannounce and import from other clients";

```suggestion
    description = "Cli to manage qBittorrent";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
