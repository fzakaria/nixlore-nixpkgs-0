From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain persistentTimer option in borgbackups
Date: Mon, 07 Sep 2026 18:41:34 +0000
Message-ID: <482993.rc3952028026@nixpkgs.nixlore.dev>
In-Reply-To: <482993.rc3948461196@nixpkgs.nixlore.dev>
References: <482993@nixpkgs.nixlore.dev> <482993.rc3948461196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482993#discussion_r3952028026
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
> @@ -150,9 +150,15 @@ To backup your home directory to borgbase you have to:
> [...]
>            };
> -        }}
> +        }
> +
> +    The
> +    [persistentTimer](https://search.nixos.org/options?show=services.borgbackup.jobs.%3Cname%3E.persistentTimer)
> +    option is recommended for remote backups since this instructs the
> +    backup timer to wait before the network is online.

Huh, that is correct indeed, you are not misunderstanding it. However, I am struggling to understand why it should be wired up that way. Seems to have been added in #153346, but it was never a topic of discussion as far as I can see.

@Stunkymonkey do you happen to remember any details about this?
