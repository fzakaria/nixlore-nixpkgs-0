From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Mon, 04 Aug 2025 19:13:06 +0000
Message-ID: <429909.rc2252371761@nixpkgs.nixlore.dev>
In-Reply-To: <429909.rc2250194792@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.rc2250194792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2252371761
X-GitHub-Login: felschr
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

No other platforms are supported by the current releases.
