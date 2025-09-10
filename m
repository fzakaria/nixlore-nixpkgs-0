From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Wed, 10 Sep 2025 23:16:53 +0000
Message-ID: <440557.rc2338133998@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2338133998
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +    # Copy required shared libraries (only essential ones)
> +    cp libEGL.so libGLESv2.so libffmpeg.so $out/opt/edhm-ui/
> +
> +    # Copy application resources
> +    cp -r resources $out/opt/edhm-ui/
> +
> +    # Copy minimal locales (just English)

Being selective about locales is not a good idea though.
