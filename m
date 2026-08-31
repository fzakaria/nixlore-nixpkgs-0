From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Mon, 31 Aug 2026 12:43:53 +0000
Message-ID: <498415.rc3894551595@nixpkgs.nixlore.dev>
In-Reply-To: <498415.rc3888065190@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.rc3888065190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3894551595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  lib,
> +  python314,

Please use the unpinned python. Generally the python maintainers give a guideline to not pin it in advance as then packages tend to depend on outdated versions for no reason.
