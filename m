From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Wed, 18 Feb 2026 14:08:50 +0000
Message-ID: <490997.rc2822549783@nixpkgs.nixlore.dev>
In-Reply-To: <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2822549783
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    installShellCompletion --cmd tokstat \
> +      --bash <($out/bin/tokstat --generate bash 2>/dev/null) \
> +      --fish <($out/bin/tokstat --generate fish 2>/dev/null) \
> +      --zsh <($out/bin/tokstat --generate zsh 2>/dev/null)
> +  '';
> +
> +  meta = {
> +    description = "A CLI application to monitor token quotas across multiple AI providers";

```suggestion
    description = "CLI application to monitor token quotas across multiple AI providers";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
