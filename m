From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Thu, 18 Jun 2026 01:21:35 +0000
Message-ID: <532664.rc3432423646@nixpkgs.nixlore.dev>
In-Reply-To: <532664.rc3429326011@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.rc3429326011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3432423646
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tala/package.nix b/pkgs/by-name/ta/tala/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    install -Dm755 bin/d2plugin-tala -t $out/bin/
> +    installManPage man/d2plugin-tala.1 man/tala.1
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Proprietary layout engine plugin for D2";

I've added passthru testing but that's about all I can see as possible for TALA
