From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Fri, 22 Aug 2025 14:32:52 +0000
Message-ID: <435059.rc2293903635@nixpkgs.nixlore.dev>
In-Reply-To: <435059.patch.fb9709ef29ec@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.patch.fb9709ef29ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2293903635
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

I really don't think this should be a valid reason to drop modules. There are probably hundreds of modules in NixOS that aren't supported by upstream simply because they're running on NixOS and not on whatever Docker container they want you to use.

The point of a distribution is to distribute software. Docker is just another distribution. Fedora wouldn't remove software from their repos just because upstream uses Ubuntu containers for their CI.

I am okay with this being removed by the virtue of being unmaintained, but if it's still working... is it actually necessary?
