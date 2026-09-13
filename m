From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 18:20:36 +0000
Message-ID: <559642.rc4000456286@nixpkgs.nixlore.dev>
In-Reply-To: <559642.rc4000202776@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.rc4000202776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000456286
X-GitHub-Login: phanirithvij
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

There is no upstream issue for this. I'll create one and link it here.
