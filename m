From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam29Packages.erlang: 29.0-rc1 -> 29.0-rc2
Date: Thu, 19 Mar 2026 17:07:45 +0000
Message-ID: <501363.rc2961473126@nixpkgs.nixlore.dev>
In-Reply-To: <501363.patch.22ee86d794e2@nixpkgs.nixlore.dev>
References: <501363@nixpkgs.nixlore.dev> <501363.patch.22ee86d794e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501363#discussion_r2961473126
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4967,7 +4967,6 @@ with pkgs;
>  
>    inherit (beam.interpreters)
>      erlang
> -    erlang_29

I'm removing this unless someone objects. I'd really like to push people to use the package sets instead of all these top-level aliases.
