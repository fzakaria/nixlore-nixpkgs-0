From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 09:10:50 +0000
Message-ID: <572065.rc4302158778@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232324183@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4302158778
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -:::
> -
> -Only acts on ASCII characters.
> -Unicode characters are passed through unchanged.
> -````
> +* prose follows the [style guide](./styleguide.md);
> +* source file follows custom [markdown syntax](#syntax);
> +* technical writing follows [Diátaxis](https://nix.dev/contributing/documentation/diataxis).

I reverted the change at https://github.com/NixOS/nixpkgs/pull/572065/commits/47a4557c2d34a1d1bf06718a1f552a22b707cf25
