From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: 0.18.5.1 -> 0.18.5.4 & monero-gui: 0.18.5.2 -> 0.18.5.4
Date: Thu, 29 Oct 2026 09:13:55 +0000
Message-ID: <580089.rc4410527015@nixpkgs.nixlore.dev>
In-Reply-To: <580089.patch.510ed3c3618f@nixpkgs.nixlore.dev>
References: <580089@nixpkgs.nixlore.dev> <580089.patch.510ed3c3618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580089#discussion_r4410527015
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
> @@ -38,13 +39,14 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "monero-project";
>      repo = "monero";
>      rev = "v${version}";
> -    hash = "sha256-RxuhR+GH4Y5kSzNxsqJklRWMbq1K82K3A2V+6JqYR98=";
> +    hash = "sha256-IVHnu2w13x3VI06iofkBUvktd1hzIYbpc9yB1Ky4d3k=";
> +    deepClone = true; # fetch tags to set VERSIONTAG to "release"

I'm not sure what do you mean, but I doubt that cloning the entire repo is the right solution.
