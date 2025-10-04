From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 26.0.1-57243 -> 26.1.1-57288
Date: Sat, 04 Oct 2025 10:25:24 +0000
Message-ID: <448165.rc2403897153@nixpkgs.nixlore.dev>
In-Reply-To: <448165.rc2403895140@nixpkgs.nixlore.dev>
References: <448165@nixpkgs.nixlore.dev> <448165.rc2403895140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448165#discussion_r2403897153
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -590,7 +598,7 @@ in
>  
>          netatop = callPackage ../os-specific/linux/netatop { };
>  
> -        prl-tools = callPackage ../os-specific/linux/prl-tools { };
> +        prl-tools = throw "Parallel Tools no longer provide any kernel module, please use pkgs.prl-tools instead.";

Thanks for your patience :heart: ! I have fixed it in the latest iteration.
