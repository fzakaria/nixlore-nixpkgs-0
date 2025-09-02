From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 13:15:37 +0000
Message-ID: <438978.rc2316064684@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314585204@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314585204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2316064684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +      mkdir -p $out/bin
> +      cp -r . $out
> +
> +      substituteInPlace $out/studio/spec/${platform}/include/config.sh --replace-fail /bin/ ""
> +      makeWrapper $out/studio/spec/${platform}/bin/estudio $out/bin/estudio \
> +        --set ISE_EIFFEL $out \
> +        --set ISE_PLATFORM ${platform} \

see https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2316063928
