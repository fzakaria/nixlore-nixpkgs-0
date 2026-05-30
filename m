From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redisjson: init at 8.10.0; redistimeseries: init at 8.10.1
Date: Sat, 30 May 2026 19:50:20 +0000
Message-ID: <525226.rc3329221555@nixpkgs.nixlore.dev>
In-Reply-To: <525226.patch.50685831c8e6@nixpkgs.nixlore.dev>
References: <525226@nixpkgs.nixlore.dev> <525226.patch.50685831c8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525226#discussion_r3329221555
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redistimeseries/package.nix b/pkgs/by-name/re/redistimeseries/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    mkdir -p $out/lib
> +    cp bin/*/*.so $out/lib
> +
> +    runHook postInstall
> +  '';
> +
> +  # Try to keep redis modules in sync with the version of redis.
> +  passthru = {

Could be collapsed into `passthru.updateScript`
