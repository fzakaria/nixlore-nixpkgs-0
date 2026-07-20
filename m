From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Mon, 20 Jul 2026 19:08:13 +0000
Message-ID: <542443.rc3616860948@nixpkgs.nixlore.dev>
In-Reply-To: <542443.rc3615033756@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.rc3615033756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3616860948
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/setup-hook.sh b/pkgs/by-name/ka/kalamine/setup-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +  if [ -z "${buildPhase-}" ]; then
> +    buildPhase=kalamineBuildPhase
> +  fi
> +
> +  if [ -z "${installPhase-}" ]; then
> +    installPhase=kalamineInstallPhase
> +  fi
> +fi

I think you're thinking this is a very useful generalist builder :D, but this is a good point anyways. Done.
