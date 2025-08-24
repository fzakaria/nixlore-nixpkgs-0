From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 07:57:58 +0000
Message-ID: <436160.rc2296557095@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296557095
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +    postFixup = ''
> +      makeWrapper ${pythonEnv}/bin/python3 $out/bin/nmgui \
> +        --add-flags "$out/opt/nmgui/app/main.py" \
> +        "''${gappsWrapperArgs[@]}"
> +    '';
> +
> +    meta = {

can we get a changelog url and supported platforms?
For a changelog url, you could reference something like `"https://github.com/s-adi-dev/nmgui/releases/tag/${finalAttrs.src.tag}"`
