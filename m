From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Mon, 21 Jul 2025 17:06:37 +0000
Message-ID: <425585.rc2219772995@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc2218137448@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc2218137448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r2219772995
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm444 docs/plwm.1 -t $out/share/man/man1/
> +    install -Dm444 config/config.pl -t $out/share/doc/plwm/examples/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Seeker04/plwm/";

Thanks! Updated as suggested.
