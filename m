From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Mon, 24 Nov 2025 18:30:46 +0000
Message-ID: <462287.rc2557309622@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2556620219@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2556620219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2557309622
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +    credentials = lib.mkOption {
> +      type =
> +        with lib.types;
> +        attrsOf (oneOf [
> +          str
> +          (coercedTo path toString str)
> +        ]);

No problem, I'm happy I could learn something too :)
