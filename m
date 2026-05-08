From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Fri, 08 May 2026 14:23:45 +0000
Message-ID: <517626.rc3209298664@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3200770458@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3200770458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3209298664
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "aarch64-darwin" = {
> +      url = "https://registry.npmjs.org/hunkdiff-darwin-arm64/-/hunkdiff-darwin-arm64-${version}.tgz";
> +      hash = "sha256-LW+wOmh32a86zulfoTAe2BZgE5MnOC2F6SRrLn/rKLw=";
> +    };
> +  };
> +
> +  src = fetchzip {
> +    inherit (sources.${stdenv.hostPlatform.system}) url hash;

Nice, done!

I'd also vote for merging as is. This approach is working and doesn't require touching anything in the upstream repo.
