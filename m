From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.636.3
Date: Tue, 14 Oct 2025 08:06:47 +0000
Message-ID: <451628.rc2428278608@nixpkgs.nixlore.dev>
In-Reply-To: <451628.rc2426315199@nixpkgs.nixlore.dev>
References: <451628@nixpkgs.nixlore.dev> <451628.rc2426315199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451628#discussion_r2428278608
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 ./speakeasy $out/bin/speakeasy
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    sources = {

This is done in the recent commit, please start another conversation if any issues.
Tests are not needed, but I have converted to `finalAttrs` so tests shouldn't be hard to do if necessary if needed for nixostests.
