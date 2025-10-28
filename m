From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: add darwin-maintainers
Date: Tue, 28 Oct 2025 09:05:23 +0000
Message-ID: <456407.rc2468596824@nixpkgs.nixlore.dev>
In-Reply-To: <456407.patch.19edfd75a9f7@nixpkgs.nixlore.dev>
References: <456407@nixpkgs.nixlore.dev> <456407.patch.19edfd75a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456407#discussion_r2468596824
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -254,6 +254,105 @@ with lib.maintainers;
>      enableFeatureFreezePing = true;
>    };
>  
> +  darwin-maintainers = {

You just need `darwin-maintainers.github = "darwin-maintainers";`, because it's synced automatically now :)
