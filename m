From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ookla-speedtest: split man output
Date: Fri, 30 Jan 2026 16:46:19 +0000
Message-ID: <485344.rc2747122885@nixpkgs.nixlore.dev>
In-Reply-To: <485344.patch.ce1481034ad8@nixpkgs.nixlore.dev>
References: <485344@nixpkgs.nixlore.dev> <485344.patch.ce1481034ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485344#discussion_r2747122885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ookla-speedtest/package.nix b/pkgs/by-name/oo/ookla-speedtest/package.nix
> @@ -48,9 +48,14 @@ stdenv.mkDerivation {
>  
>    installPhase = ''
>      install -D speedtest $out/bin/speedtest
> -    install -D speedtest.5 $out/share/man/man5/speedtest.5
> +    install -D speedtest.5 $man/share/man/man5/speedtest.5

nit: that should use installManPage
