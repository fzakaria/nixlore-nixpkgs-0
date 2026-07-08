From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Wed, 08 Jul 2026 18:49:35 +0000
Message-ID: <539500.rc3546500768@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3545056670@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3545056670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3546500768
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -581,6 +581,96 @@ rec {
> [...]
> +    => "/nix/store/0y95mgmlrs8cayv2cnj23xjfljwhlib0-vscodium-1.121.03429/Applications/VSCodium.app"
> +    getApplication pkgs.slack
> +    => "/nix/store/g52cl8dblki8dr5bkr0vajpkralkmhi0-slack-4.49.89/Applications/Slack.app"
> +    ```
> +
> +    :::
> +  */
> +  getApplication =

Yeah I agree. https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-4912918246

I think conditionals would be messy and annoying. What do you think of `getDarwinApp`?
