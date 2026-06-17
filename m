From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Wed, 17 Jun 2026 15:18:58 +0000
Message-ID: <532664.rc3429326011@nixpkgs.nixlore.dev>
In-Reply-To: <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3429326011
X-GitHub-Login: RossSmyth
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

Are there any tests that can be ran to ensure it was built correctly?
