From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: add soundcloud
Date: Tue, 03 Mar 2026 14:18:57 +0000
Message-ID: <494559.rc2878538792@nixpkgs.nixlore.dev>
In-Reply-To: <494559.rc2869264629@nixpkgs.nixlore.dev>
References: <494559@nixpkgs.nixlore.dev> <494559.rc2869264629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494559#discussion_r2878538792
X-GitHub-Login: SuperSandro2000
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
> +    license = lib.licenses.mit;

Oh, that would make sense. 😅
