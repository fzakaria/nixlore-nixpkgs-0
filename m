From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprviz: init at 0.6.1
Date: Sat, 13 Sep 2025 09:32:42 +0000
Message-ID: <442448.rc2346230835@nixpkgs.nixlore.dev>
In-Reply-To: <442448.patch.3e937aa5eeb6@nixpkgs.nixlore.dev>
References: <442448@nixpkgs.nixlore.dev> <442448.patch.3e937aa5eeb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442448#discussion_r2346230835
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25941,6 +25941,12 @@
> [...]
>      githubId = 4322055;
>    };
> +  timasoft = {
> +    name = "Timofey Klester";
> +    email = "tima.klester@yandex.ru";
> +    github = "timasoft";
> +    githubId = 74288993;
> +  };

maintainer addition must be a separate commit (within this PR! don't open a new one, just rebase a bit and force push), that precedes the newly added content
