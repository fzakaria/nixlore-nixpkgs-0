From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Mon, 19 Oct 2026 20:09:19 +0000
Message-ID: <573844.rc4318328728@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.5ae635851f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4318328728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-timeline-xt/package.nix b/pkgs/by-name/no/non-timeline-xt/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  };
> +
> +  flSrc = fetchFromGitHub {
> +    owner = "Stazed";
> +    repo = "non-FL";
> +    rev = "37158cd7b23d47ab150a82381d7cd3536c473854";
> +    hash = "sha256-DoEdaQCaohZFQcoaK0HgICQy03IjStD/gPaMbk4rAKA=";
> +  };

Then re-use them from the src from there
