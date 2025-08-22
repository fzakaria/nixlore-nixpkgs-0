From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Fri, 22 Aug 2025 15:37:09 +0000
Message-ID: <435059.rc2294069504@nixpkgs.nixlore.dev>
In-Reply-To: <435059.rc2293903635@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.rc2293903635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2294069504
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -109,6 +109,10 @@
>  
>  - The Pocket ID module ([`services.pocket-id`][#opt-services.pocket-id.enable]) and package (`pocket-id`) has been updated to 1.0.0. Some environment variables have been changed or removed, see the [migration guide](https://pocket-id.org/docs/setup/migrate-to-v1/).
>  
> +- `services.seafile` has been removed, as non-docker installations are no longer supported as of major version 13.

It is also unmaintained and more painful each version to keep working, even before 13. 12 already is broken for binary installations and requires patching the source to allow configuring the port used.
