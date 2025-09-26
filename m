From: "b2dennis" <b2dennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storii: init at 0-unstable-2025-09-26
Date: Fri, 26 Sep 2025 20:00:56 +0000
Message-ID: <446398.rc2383374663@nixpkgs.nixlore.dev>
In-Reply-To: <446398.rc2383107971@nixpkgs.nixlore.dev>
References: <446398@nixpkgs.nixlore.dev> <446398.rc2383107971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446398#discussion_r2383374663
X-GitHub-Login: b2dennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storii/package.nix b/pkgs/by-name/st/storii/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  xorg,
> +}:
> +
> +buildGoModule rec {
> +  pname = "storii";
> +  version = "1.0.1";

I had a previous version of storii installed locally through version 1.0.0 of this package.nix. The package.nix here provides a newer commit of storii, hence I changed it to 1.0.1. If needed, I can change this to 1.0.0, I just figured, it wouldn't be that big of a deal - I am new to Nix and NixOS, so I am not 100% familiar with all best practices and conventions.
