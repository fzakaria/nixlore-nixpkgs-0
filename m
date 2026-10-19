From: "filipkania" <filipkania@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limboole: init at 1.2
Date: Mon, 19 Oct 2026 19:09:24 +0000
Message-ID: <576007.rc4317751229@nixpkgs.nixlore.dev>
In-Reply-To: <576007.rc4317096753@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev> <576007.rc4317096753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007#discussion_r4317751229
X-GitHub-Login: filipkania
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace configure.sh \
> +      --replace-fail 'CC=gcc' 'CC=''$CC'
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure.sh --picosat --lingeling
> +  '';

This looks much better now, thanks! :)
