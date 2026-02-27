From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: add soundcloud
Date: Fri, 27 Feb 2026 08:57:42 +0000
Message-ID: <494559.rc2863267748@nixpkgs.nixlore.dev>
In-Reply-To: <494559.patch.8bdf36992c6f@nixpkgs.nixlore.dev>
References: <494559@nixpkgs.nixlore.dev> <494559.patch.8bdf36992c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494559#discussion_r2863267748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcloudpy/default.nix b/pkgs/development/python-modules/soundcloudpy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "soundcloudpy" ];
> +
> +  meta = {
> +    description = "Python wrapper for the v2 SoundCloud API";
> +    homepage = "https://github.com/7x11x13/soundcloud.py";
> +    license = lib.licenses.asl20;

MIT license
