From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Mon, 04 Aug 2025 00:05:21 +0000
Message-ID: <429909.rc2250194792@nixpkgs.nixlore.dev>
In-Reply-To: <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2250194792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Two-factor authentication manager with optional sync";
> +    homepage = "https://proton.me/authenticator";
> +    license = lib.licenses.unfree; # source not yet published
> +    maintainers = with lib.maintainers; [ felschr ];
> +    platforms = [ "x86_64-linux" ];

I'm not sure if this should be `platforms = lib.platforms.linux;` instead.  Does it not work on non-x86 Linux?
