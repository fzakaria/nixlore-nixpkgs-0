From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 00:19:05 +0000
Message-ID: <514876.rc3222926514@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3221153044@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3221153044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3222926514
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "frobby";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-aCNh73OAN7WT1xJWz8/v4wG3jwdIrAiKf0l6vya5QzU=";
> +  };
> +

> Okay, committing now. This seems like we can fix in upstream too (I'll look into this later today).

@alejo7797 I was able to get a fix for this into upstream and they even bumped the version number to `v0.9.9`!
