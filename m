From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Wed, 31 Dec 2025 04:07:25 +0000
Message-ID: <465532.rc2654770908@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2654770908
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut/package.nix b/pkgs/by-name/di/diskonaut/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  meta = with lib; {
> +    description = "Terminal disk space navigator";
> +    homepage = "https://github.com/neunenak/diskonaut";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      evanjs

you can add yourself as a maintainer @neunenak instead of the previous maintainers of the removed package https://github.com/NixOS/nixpkgs/pull/376644

Because this is your fork.
