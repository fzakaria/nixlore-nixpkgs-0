From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Tue, 02 Sep 2025 04:24:58 +0000
Message-ID: <435059.rc2314878401@nixpkgs.nixlore.dev>
In-Reply-To: <435059.rc2293903635@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.rc2293903635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2314878401
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -109,6 +109,10 @@
>  
>  - The Pocket ID module ([`services.pocket-id`][#opt-services.pocket-id.enable]) and package (`pocket-id`) has been updated to 1.0.0. Some environment variables have been changed or removed, see the [migration guide](https://pocket-id.org/docs/setup/migrate-to-v1/).
>  
> +- `services.seafile` has been removed, as non-docker installations are no longer supported as of major version 13.

I don't feel comfortable approving this, as I really don't approve of "upstream only supporting docker" as a reason for us to abandon a package, but I've dismissed my review as to not block this.
