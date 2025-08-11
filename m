From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Mon, 11 Aug 2025 11:16:43 +0000
Message-ID: <432183.rc2266389393@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2265334316@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2265334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2266389393
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -15,6 +15,8 @@
>    legendary-heroic,
>    nile,
>    comet-gog,
> +  galaxy-dummy-service,
> +  heroic-epic-integration,

Thanks for the detailed rundown.  ~~I'll set up pinning of the helper programs in a separate PR.~~

EDIT: Decided to do it in this PR.
