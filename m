From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 21:45:25 +0000
Message-ID: <553786.rc3808159340@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3804761946@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3804761946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3808159340
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -92,6 +102,27 @@ jobs:
>                'pkgs/top-level/release-supported-systems.json',
>              ].includes(file))) core.setOutput('pr', true)
>  
> +  github-script-tests:

Oops, I had forgotten... #554075
