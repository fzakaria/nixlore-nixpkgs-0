From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 13:27:56 +0000
Message-ID: <490985.rc2859038829@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.6695f67de57c@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.6695f67de57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859038829
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1027,3 +1027,75 @@ fetchItchIo {
>    upload = "13371354";
>  }
>  ```
> +
> +## `fetchTraefikPlugin` {#sec-pkgs-fetchers-fetchtraefikplugin}
> +

Something I forgot to mention here is that this is based on fetchzip, and the same parameters that apply to fetchzip can be used here.
