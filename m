From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Mon, 17 Aug 2026 18:37:59 +0000
Message-ID: <553381.rc3797886093@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3797886093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  # Nixpkgs carries versions newer than the upper bounds the wheel declares:
> +  # websockets 16.1 (wheel wants <16), cron-descriptor 2.1.0 (<2) and croniter
> +  # 6.2.4 (<3). The cron-descriptor and croniter APIs used here (Options,
> +  # get_description, croniter, is_valid, match) are unchanged in those releases.
> +  # websockets is not imported directly; it is only reached through
> +  # slack_sdk.socket_mode.websockets, so Slack socket mode is the one path that
> +  # the newer major version could affect and it is not exercised by the build.

Please condense those comments down, I assume this can be a one line sentence
