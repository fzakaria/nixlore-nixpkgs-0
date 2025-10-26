From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sun, 26 Oct 2025 11:21:21 +0000
Message-ID: <454672.rc2463742534@nixpkgs.nixlore.dev>
In-Reply-To: <454672.rc2462342264@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev> <454672.rc2462342264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2463742534
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "christofmuc";
> +    repo = "knobkraft-orm";
> +    rev = version;
> +    leaveDotGit = true;
> +    deepClone = true;
> +    fetchSubmodules = true;

I ended up adding the necessary changes to the already existing patch. The maintainer will apply these (or at least similar changes) for the next release.
