From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Wed, 10 Sep 2025 21:08:27 +0000
Message-ID: <438728.rc2337916827@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2337217346@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2337217346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2337916827
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,43 +1,75 @@
> [...]
> +  # TODO: Add nushell completion once #428168 hits unstable
> +  postInstall = ''
> +    installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
> +
> +    installShellCompletion --cmd tv \
> +      television/utils/shell/completion.bash \
> +      television/utils/shell/completion.fish \
> +      television/utils/shell/completion.zsh

There is no reason to do this.
