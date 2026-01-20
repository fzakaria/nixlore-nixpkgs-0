From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.5.4 -> 4.5.5
Date: Tue, 20 Jan 2026 21:37:50 +0000
Message-ID: <482021.rc2710159591@nixpkgs.nixlore.dev>
In-Reply-To: <482021.rc2709685836@nixpkgs.nixlore.dev>
References: <482021@nixpkgs.nixlore.dev> <482021.rc2709685836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482021#discussion_r2710159591
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -5,14 +5,14 @@
> [...]
>      owner = "mastodon";
>      repo = "mastodon";
>      rev = "v${version}";
> -    hash = "sha256-nA5lxp8U+UtwrfLqvQmThMIQBdkx5rSc3P0MBrMwwSU=";
> +    hash = "sha256-3tu7HYrJ+32yIgO6zVBokPTt66zICZOBzRFAeEVidWo=";
>      passthru = {
>        inherit version;
>        yarnHash = "sha256-2MOl6kHidkGU2I/cZaUmbQCiEl9SDfL/j9fT/6eNdFA=";

No need to update `yarnHash`, there have been no changes to `package.json` or `yarn.lock` since 2 months.
https://github.com/mastodon/mastodon/compare/v4.5.4...v4.5.5
