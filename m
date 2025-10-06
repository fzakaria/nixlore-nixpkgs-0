From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Mon, 06 Oct 2025 07:59:28 +0000
Message-ID: <448901.rc2405251196@nixpkgs.nixlore.dev>
In-Reply-To: <448901.rc2405147207@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev> <448901.rc2405147207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#discussion_r2405251196
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  env = {
> +    # Used upstream: https://github.com/atuinsh/desktop/blob/2f9a90963c4a6299bf35d8a49b0a2ffb8a28ee32/.envrc.
> +    NODE_OPTIONS = "--max-old-space-size=5120";
> +  };
> +
> +  preBuild = ''
> +    npm rebuild ts-tiny-activerecord
> +  '';

I modified the derivation similarly to what you used here, but fixed it to actually compile. Let me know if it is better now.
