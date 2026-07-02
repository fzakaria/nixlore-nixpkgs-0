From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge: 1.26.0-unstable-2024-08-27 -> unstable-2026-06-05-5000072
Date: Thu, 02 Jul 2026 10:27:11 +0000
Message-ID: <529989.rc3512309575@nixpkgs.nixlore.dev>
In-Reply-To: <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
References: <529989@nixpkgs.nixlore.dev> <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529989#discussion_r3512309575
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matterbridge/package.nix b/pkgs/by-name/ma/matterbridge/package.nix
> @@ -2,28 +2,31 @@
> [...]
> -    maintainers = with lib.maintainers; [ ryantm ];
> +    description = "Multi-protocol chat bridge (IRC, Matrix, XMPP, Discord, Telegram, etc…) for Mattermost";
> +    homepage = "https://github.com/matterbridge-org/matterbridge";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ ymarkus ];
>      mainProgram = "matterbridge";
>    };
> -}

Please restore the last line
