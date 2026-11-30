From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Mon, 30 Nov 2026 15:45:36 +0000
Message-ID: <592528.rc4741589531@nixpkgs.nixlore.dev>
In-Reply-To: <592528.rc4740208249@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev> <592528.rc4740208249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#discussion_r4741589531
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0wm-server/package.nix b/pkgs/by-name/_0/_0wm-server/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version=branch"
> +        "--version-regex=(0-unstable-.*)"
> +        "--subpackage=mock-ap"

It was called `mock-ap` before and I renamed it to `ap-mock`, but forgot to replace it here. Fixed.
