From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sat, 14 Mar 2026 21:44:12 +0000
Message-ID: <499866.rc2935866987@nixpkgs.nixlore.dev>
In-Reply-To: <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev> <499866.patch.09c46eb4a36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#discussion_r2935866987
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
> @@ -127,12 +134,14 @@
> [...]
>            + f"-u {session}:session "
>            + "-H 'Accept: application/json' "
>            + "-H 'Content-Type: application/json' "
>            + "-H 'x-requested-by: cli'"
>            + ' | jq \'.total_results\' | xargs echo)" = "1"'
>        )
> +
> +      machine.shutdown()

Is there a specific reason to explicitly shut it down or it's a new convention?
