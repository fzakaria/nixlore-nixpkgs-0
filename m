From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Mon, 21 Jul 2025 17:05:57 +0000
Message-ID: <425585.rc2219771682@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc2218135303@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc2218135303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r2219771682
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Seeker04";
> +    repo = "plwm";
> +    rev = "v${version}";
> +    sha256 = "sha256-BeqANNV3PZZGsEzy3EMtWLbLzFto/ROhLM0jqPVyDCQ=";
> +  };

Thanks! Updated as suggested.
