From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Nextcloud updates (32.0.8, 33.0.2)
Date: Mon, 06 Apr 2026 10:32:27 +0000
Message-ID: <507220.rc3039021492@nixpkgs.nixlore.dev>
In-Reply-To: <507220@nixpkgs.nixlore.dev>
References: <507220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507220#discussion_r3039021492
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/31.json b/pkgs/servers/nextcloud/packages/31.json
> @@ -20,15 +20,25 @@
>      ]
>    },
>    "calendar": {
> -    "hash": "sha256-Z3wkgstg+BcpLHI4bGkccvYpu8enijY6HnxpqfYxrBI=",

Note that I re-run generate.sh on the branch instread of trying to fix conflicts @provokateurin 

Technically 31 is not supported by upstream anymore. Not sure how we feel about updating/adding these apps now? Do we generally not update these on backports?
