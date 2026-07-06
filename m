From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Mon, 06 Jul 2026 01:57:44 +0000
Message-ID: <533820.rc3526080252@nixpkgs.nixlore.dev>
In-Reply-To: <533820.rc3517591785@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.rc3517591785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3526080252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/package.nix b/pkgs/by-name/fi/fire-alpaca/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      worldwide, supports 10 languages.
> +    '';
> +    homepage = "https://firealpaca.com";
> +    license = lib.licenses.unfree;
> +    mainProgram = "fire-alpaca";
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    platforms = [
> +      "aarch64-darwin"

`x86_64-darwin` is deprecated in Nixpkgs.
