From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 15:49:24 +0000
Message-ID: <560735.rc3951191622@nixpkgs.nixlore.dev>
In-Reply-To: <560735.rc3946548366@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.rc3946548366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3951191622
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    description = "Windscribe Desktop VPN Client and Helper Suite";
> +    homepage = "https://windscribe.com";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ aliheidary1381 ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ]; # To future contributors: darwin is possible, but needs more patches. You're on your own.

Thx!
