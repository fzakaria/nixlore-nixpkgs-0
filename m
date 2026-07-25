From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: migrate overseerr to seerr
Date: Sat, 25 Jul 2026 02:07:41 +0000
Message-ID: <450096.rc3649094069@nixpkgs.nixlore.dev>
In-Reply-To: <450096@nixpkgs.nixlore.dev>
References: <450096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450096#discussion_r3649094069
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -259,6 +259,10 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `opengfw` package and `services.opengfw` module have been removed as the upstream GitHub repository and website have been shut down.
> 
> +- `services.overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`; you can migrate the existing services to `services.seerr`. Notable breaking changes:

Along with this, please add an entry to `nixos/modules/rename.nix` so that users get good errors on how to migrate. Telling them to migrate to `services.seerr` should be sufficient.
