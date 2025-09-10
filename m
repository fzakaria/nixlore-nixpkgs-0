From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Wed, 10 Sep 2025 23:20:25 +0000
Message-ID: <440557.rc2338141537@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2338141537
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    cp -r resources $out/opt/edhm-ui/
> +
> +    # Copy minimal locales (just English)
> +    mkdir -p $out/opt/edhm-ui/locales
> +    cp locales/en-US.pak $out/opt/edhm-ui/locales/
> +
> +    # Create wrapper script
> +    makeBinaryWrapper $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui

Should just be a symlink, shouldn't need a wrapper anymore.
