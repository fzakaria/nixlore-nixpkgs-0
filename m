From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 23:04:41 +0000
Message-ID: <553786.rc3808756529@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3804761946@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3804761946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3808756529
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -92,6 +102,27 @@ jobs:
>                'pkgs/top-level/release-supported-systems.json',
>              ].includes(file))) core.setOutput('pr', true)
>  
> +  github-script-tests:

I will, to align. ~~Is there a reason why these new checks don't use pinned node from shell.nix?~~ I think mdaniels5757 touched on it above.
