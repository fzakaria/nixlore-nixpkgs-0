From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:50:37 +0000
Message-ID: <478575.rc2678728225@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678728225
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
> @@ -1,57 +1,57 @@
> [...]
> -  productShort,
> -  src,
> -  version,
> -  passthru,
> -
> -  plugins ? [ ],
> +  excludeDrvArgNames,
>    ...

Can these historic `...` be dropped?
