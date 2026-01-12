From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprdynamicmonitors: init at 1.4.0
Date: Mon, 12 Jan 2026 16:02:34 +0000
Message-ID: <479383.rc2682918846@nixpkgs.nixlore.dev>
In-Reply-To: <479383.patch.fffb803b6aa7@nixpkgs.nixlore.dev>
References: <479383@nixpkgs.nixlore.dev> <479383.patch.fffb803b6aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479383#discussion_r2682918846
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprdynamicmonitors/package.nix b/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --bash <($out/bin/hyprdynamicmonitors completion bash) \
> +      --fish <($out/bin/hyprdynamicmonitors completion fish) \
> +      --zsh <($out/bin/hyprdynamicmonitors completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "Dynamic monitor configuration for Hyprland";
> +    homepage = "https://fiffeek/hyprdynamicmonitors";

```suggestion
    homepage = "https://github.com/fiffeek/hyprdynamicmonitors";
```
