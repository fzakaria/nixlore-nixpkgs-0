From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Tue, 21 Apr 2026 23:36:05 +0000
Message-ID: <432474.rc3120828081@nixpkgs.nixlore.dev>
In-Reply-To: <432474.rc3117877102@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.rc3117877102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r3120828081
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holesail/package.nix b/pkgs/by-name/ho/holesail/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  npmDepsHash = "sha256-WRgC0IH/1Tuw69HQ7Nyf07lAI6SjOpYkIkux9vj8gLw=";
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;
> +

Oh, sorry for missing that. After looking around a bit I think a fix has already been merged to staging in #487974, and will be merged to master in #507470. I'm not sure what the timeline for that PR to get merged would be but I suspect it will be in the near future. (If I cherry-pick that commit it works.) For now I think there's nothing to do but wait -- thanks for sticking through this.
