From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 10 Oct 2026 12:18:04 +0000
Message-ID: <572065.rc4237580452@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232324183@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4237580452
X-GitHub-Login: hsjobeki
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

Hm i think this would be confusing to understand. All documentation writing should simply follow the styleguide.

We borrow concepts from diataxis, most notably the distinction between "guides" and "reference"
