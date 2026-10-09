From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buzz-desktop: init at 0.5.28
Date: Fri, 09 Oct 2026 08:14:27 +0000
Message-ID: <571723.rc4228065473@nixpkgs.nixlore.dev>
In-Reply-To: <571723.patch.738a79d7eb75@nixpkgs.nixlore.dev>
References: <571723@nixpkgs.nixlore.dev> <571723.patch.738a79d7eb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723#discussion_r4228065473
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,430 @@
> [...]
> +  bash,
> +  gitMinimal,
> +  ffmpeg-headless,
> +  cacert,
> +  coreutils,
> +
> +  config,
> +  cudaSupport ? config.cudaSupport,

Why do we need `cudaSupport` and `rocmSupport` here? i think it's better to use `torch` pattern. 
inherit meshLlm's gpu support configuration?
