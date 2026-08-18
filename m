From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 14:04:45 +0000
Message-ID: <553786.rc3804789811@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3804761946@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3804761946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3804789811
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -92,6 +102,27 @@ jobs:
>                'pkgs/top-level/release-supported-systems.json',
>              ].includes(file))) core.setOutput('pr', true)
>  
> +  github-script-tests:

@booxter did you see 061cfadef2fab1cf9c108aa8b1577f21a0eda901 and parents (dropped from #550500)? Ideally we should align the two approaches or at least consider which approach is better in any areas where they diverge.

@mdaniels5757: do you still intend to land that separately or is there anything from it you'd rather integrate into/after this PR?
