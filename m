From: "bvcxza" <bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: 0.18.5.1 -> 0.18.5.4 & monero-gui: 0.18.5.2 -> 0.18.5.4
Date: Fri, 30 Oct 2026 11:26:40 +0000
Message-ID: <580089.rc4423102342@nixpkgs.nixlore.dev>
In-Reply-To: <580089.rc4410527015@nixpkgs.nixlore.dev>
References: <580089@nixpkgs.nixlore.dev> <580089.rc4410527015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580089#discussion_r4423102342
X-GitHub-Login: bvcxza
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

Is not a problem?

https://github.com/user-attachments/assets/ff90623e-5536-42b6-9a62-5248bcfa0f45
https://github.com/user-attachments/assets/e58fb44b-e0b0-43e6-9890-8f290f67ac82

If it is a problem, fetching tags is needed to solve it
