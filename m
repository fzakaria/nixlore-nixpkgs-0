From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-passthrough: cleanup, change version to be 0-unstable format, add nix-update-script, add maintainer l1npengtul
Date: Thu, 23 Oct 2025 14:02:29 +0000
Message-ID: <454885.rc2455259846@nixpkgs.nixlore.dev>
In-Reply-To: <454885.rc2455244368@nixpkgs.nixlore.dev>
References: <454885@nixpkgs.nixlore.dev> <454885.rc2455244368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454885#discussion_r2455259846
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jack-passthrough/package.nix b/pkgs/by-name/ja/jack-passthrough/package.nix
> @@ -26,22 +27,28 @@ stdenv.mkDerivation {
> [...]
>        ports. Common uses include tricking stubborn applications into creating
>        more ports than they normally would or to prevent them from
>        auto-connecting to certain things.
>      '';
> -    # license unknown: https://github.com/guysherman/jack-passthrough/issues/2
> -    license = licenses.unfree;
> -    maintainers = [ maintainers.PowerUser64 ];
> +    #

Must've forgot :p
