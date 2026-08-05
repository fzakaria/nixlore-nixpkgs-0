From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 05 Aug 2026 17:16:25 +0000
Message-ID: <546792.rc3722587709@nixpkgs.nixlore.dev>
In-Reply-To: <546792.rc3719914874@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev> <546792.rc3719914874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#discussion_r3722587709
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  symlinkJoin,
> +  makeWrapper,
> +  npb-unwrapped,
> +
> +  git,
> +  net-tools,
> +  nix,
> +  nix-eval-jobs,

Omg finally lazy trees, sort-of, in non-detsys nix?? Good catch
