From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: add support for node24
Date: Sun, 17 Aug 2025 12:00:17 +0000
Message-ID: <434377.rc2280851341@nixpkgs.nixlore.dev>
In-Reply-To: <434377.rc2280802772@nixpkgs.nixlore.dev>
References: <434377@nixpkgs.nixlore.dev> <434377.rc2280802772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434377#discussion_r2280851341
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -268,6 +281,9 @@ buildDotnetModule (finalAttrs: {
>    + lib.optionalString (lib.elem "node20" nodeRuntimes) ''
>      ln -s ${nodejs_20} $out/lib/externals/node20
>    ''
> +  + lib.optionalString (lib.elem "node24" nodeRuntimes) ''
> +    ln -s ${nodejs_20} $out/lib/externals/node24

Fixed, thanks!
