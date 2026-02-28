From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Sat, 28 Feb 2026 21:22:52 +0000
Message-ID: <464976.rc2867914009@nixpkgs.nixlore.dev>
In-Reply-To: <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r2867914009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    # They don't work cause of missing blocks for Linux
> +    rm -rf samples/LocationManager
> +    rm -rf samples/MotionBasic
> +
> +    rm -rf samples/QuickTime*
> +    rm -rf samples/ios*
> +
> +    rm -rf samples/Renderer2dBasic

I would not use -f to notice when any of those paths get removed
