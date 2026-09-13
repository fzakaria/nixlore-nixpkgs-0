From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 16:49:35 +0000
Message-ID: <559642.rc4000202776@nixpkgs.nixlore.dev>
In-Reply-To: <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000202776
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -43,6 +67,21 @@ in
> [...]
> +    cleanupInterval = lib.mkOption {
> +      description = ''
> +        Systemd calendar event (e.g. `weekly`, `*:0/15`) to run the `git-pages -expire-sites` cleanup job.
> +
> +        ::: {.note}
> +        Set to `null` to disable cleanup.
> +
> +        Existing deployments without expiry set, cannot be made to be expired.

Can you link to the upstream issue about this so folks who care can learn more?
