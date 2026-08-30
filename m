From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-speed-cli: init at 1.0.8
Date: Sun, 30 Aug 2026 12:30:37 +0000
Message-ID: <557843.rc3889367321@nixpkgs.nixlore.dev>
In-Reply-To: <557843.rc3888483675@nixpkgs.nixlore.dev>
References: <557843@nixpkgs.nixlore.dev> <557843.rc3888483675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557843#discussion_r3889367321
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    longDescription = ''
> +      A CLI tool that displays network speed test results from
> +      Cloudflare's speed test service in a TUI interface.
> +    '';
> +    homepage = "https://github.com/kavehtehrani/cloudflare-speed-cli";
> +    downloadPage = "https://github.com/kavehtehrani/cloudflare-speed-cli/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/kavehtehrani/cloudflare-speed-cli/commits/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Plus;

Yes, it would appear so. Thanks!
