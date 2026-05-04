From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlybird: 4.0.0 -> 4.6.0
Date: Mon, 04 May 2026 14:47:45 +0000
Message-ID: <516358.rc3182389311@nixpkgs.nixlore.dev>
In-Reply-To: <516358.rc3182352737@nixpkgs.nixlore.dev>
References: <516358@nixpkgs.nixlore.dev> <516358.rc3182352737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516358#discussion_r3182389311
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlybird/package.nix b/pkgs/by-name/ea/earlybird/package.nix
> @@ -2,32 +2,61 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> +  nativeBuildInputs = [
> +    makeWrapper
> +    git

thank you
