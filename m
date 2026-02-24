From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Tue, 24 Feb 2026 17:50:50 +0000
Message-ID: <473544.rc2848696394@nixpkgs.nixlore.dev>
In-Reply-To: <473544.rc2837646584@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.rc2837646584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2848696394
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
> @@ -7,22 +7,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "superfly";
>      repo = "flyctl";
>      rev = "v${version}";
>      leaveDotGit = true;
> -    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
> +    hash = "sha256-0jHarrKDPr78RZYUKMzoPQ3gB1YTKbc+nOCCcY3hfVs=";

`leaveDotGit = true` was set to fix #430015.

I am not sure if there is any other way to embed the build information in flyctl. 

Any ideas here @techknowlogick @marcin-serwin?
