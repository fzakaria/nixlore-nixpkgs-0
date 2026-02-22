From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Sun, 22 Feb 2026 19:30:24 +0000
Message-ID: <473544.rc2838408976@nixpkgs.nixlore.dev>
In-Reply-To: <473544.rc2837646584@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.rc2837646584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2838408976
X-GitHub-Login: techknowlogick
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

I'm getting the same mismatch, I also believe it's likely related to the leaveDotGit too.
