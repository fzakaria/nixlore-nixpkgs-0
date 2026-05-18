From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nextcloud32: 32.0.8 -> 32.0.9, nextcloud33: 33.0.2 -> 33.0.3
Date: Mon, 18 May 2026 18:15:36 +0000
Message-ID: <521632.rc3261073139@nixpkgs.nixlore.dev>
In-Reply-To: <521632.patch.4aaba36168f8@nixpkgs.nixlore.dev>
References: <521632@nixpkgs.nixlore.dev> <521632.patch.4aaba36168f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521632#discussion_r3261073139
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/33.json b/pkgs/servers/nextcloud/packages/33.json
> @@ -479,4 +479,4 @@
>        "agpl"
>      ]
>    }
> -}
> +}

You probably added this change by accident when trying to resolve conflicts. Please remove it again.
