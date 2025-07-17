From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.omnom: test snapshot workflow
Date: Thu, 17 Jul 2025 15:35:47 +0000
Message-ID: <426121.rc2213685654@nixpkgs.nixlore.dev>
In-Reply-To: <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
References: <426121@nixpkgs.nixlore.dev> <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426121#discussion_r2213685654
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -8,10 +8,16 @@ in
>      maintainers = lib.teams.ngi.members;
>    };
>  
> +  interactive.sshBackdoor.enable = true;

Don't know if we want to include this
