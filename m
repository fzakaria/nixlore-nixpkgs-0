From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] astal.source: 0-unstable-2025-11-26 -> 0-unstable-2026-06-21
Date: Fri, 22 May 2026 19:19:40 +0000
Message-ID: <523117.rc3290777250@nixpkgs.nixlore.dev>
In-Reply-To: <523117.patch.2cfae8e16283@nixpkgs.nixlore.dev>
References: <523117@nixpkgs.nixlore.dev> <523117.patch.2cfae8e16283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523117#discussion_r3290777250
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/modules/river.nix b/pkgs/development/libraries/astal/modules/river.nix
> @@ -3,6 +3,9 @@ buildAstalModule {
>    name = "river";
>    buildInputs = [ json-glib ];
>    meta.description = "Astal module for River using IPC";
> +  # needs https://codeberg.org/kotontrion/wl-vapi-gen,
> +  # which has 11 commits and needs to be packaged
> +  meta.broken = true;

https://github.com/NixOS/nixpkgs/pull/523120
