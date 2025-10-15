From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemorosa: init at 0.3.0
Date: Wed, 15 Oct 2025 10:23:06 +0000
Message-ID: <451915.rc2432017307@nixpkgs.nixlore.dev>
In-Reply-To: <451915.rc2428549541@nixpkgs.nixlore.dev>
References: <451915@nixpkgs.nixlore.dev> <451915.rc2428549541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451915#discussion_r2432017307
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ++ uvicorn.optional-dependencies.standard;
> +
> +  pythonImportsCheck = [ "nemorosa" ];
> +
> +  meta = {
> +    description = "Specialized cross-seeding tool designed for music torrents";
> +    homepage = "https://github.com/KyokoMiki/nemorosa";
> +    changelog = "https://github.com/KyokoMiki/nemorosa/releases";

See #336454. I think the "don't nit about it" at the end is right, whatever one's personal opinion might, there is no point holding a review on this at the current stage of `meta.changelog` usage in nixpkgs.
