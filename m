From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Thu, 06 Aug 2026 19:40:35 +0000
Message-ID: <549465.rc3731482538@nixpkgs.nixlore.dev>
In-Reply-To: <549465.patch.61c0c7acdb6a@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev> <549465.patch.61c0c7acdb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#discussion_r3731482538
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
> @@ -90,12 +90,20 @@ in
> [...]
> -              };
> -
>                bot.username = botUserName;
> +
> +              bot.avatar = "remove";
> +            };
> +
> +            encryption = {

This might be useful, but I'm not sure if it's necessary.
I think, mentioning it in the example is enough.
We're just resetting the default values here, right?
Reminder: This occurs in other files of this PR too.
