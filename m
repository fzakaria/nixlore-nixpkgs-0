From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Tue, 24 Feb 2026 17:56:06 +0000
Message-ID: <473544.rc2848723525@nixpkgs.nixlore.dev>
In-Reply-To: <473544.rc2837646584@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.rc2837646584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2848723525
X-GitHub-Login: marcin-serwin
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

You can record the relevant information by using `postCheckout` and then patch the program to use the data from files instead of git. For example, see:

https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/tools/security/rekor/default.nix#L28-L34
