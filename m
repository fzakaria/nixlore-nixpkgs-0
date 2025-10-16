From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 01:55:58 +0000
Message-ID: <451514.rc2434356328@nixpkgs.nixlore.dev>
In-Reply-To: <451514.rc2433698955@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.rc2433698955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434356328
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "20230825";
> +
> +  src = fetchFromGitHub {
> +    owner = "ogapee";
> +    repo = "onscripter";
> +    rev = finalAttrs.version;
> +    hash = "sha256-XaZTtOkV+2dHmcgZ4GbyiMxRBYdwT5eHxx+r05eAmBw=";
> +  };

Yes, this is the official upstream. It's a clone of a game engine from the 2000s, with over 20 years of development history. So it's stable and has less churn these days.

I've been able to complete a whole game with this build, so functionality-wise, things should be okay.
