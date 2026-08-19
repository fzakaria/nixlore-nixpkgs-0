From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 14:37:42 +0000
Message-ID: <553786.rc3813961746@nixpkgs.nixlore.dev>
In-Reply-To: <553786.r4973046341@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.r4973046341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3813961746
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
> @@ -9,7 +9,7 @@ const typeConfig = {
>    release: ['development', 'primary'],
>    staging: ['development', 'secondary'],
>    'staging-next': ['development', 'secondary'],
> -  'staging-nixos': ['development', 'secondary'],
> +  'staging-nixos': ['development', 'secondary', 'staging-nixos'],

Same
