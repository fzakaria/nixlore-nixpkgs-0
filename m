From: "Frozenreflex" <Frozenreflex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 07:33:35 +0000
Message-ID: <459868.rc2529674548@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2529674548
X-GitHub-Login: Frozenreflex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  fetchurl,
> +}:
> +let
> +  internal = fetchurl {
> +    # This URL is weird but this is the primary source
> +    url = "http://217.154.52.44:7771/builds/trainer/1.0.0.0.zip";

We don't use this anymore.
