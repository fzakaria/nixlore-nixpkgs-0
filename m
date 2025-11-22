From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Sat, 22 Nov 2025 18:24:02 +0000
Message-ID: <463032.rc2553289695@nixpkgs.nixlore.dev>
In-Reply-To: <463032.patch.3e1a4d4ee44d@nixpkgs.nixlore.dev>
References: <463032@nixpkgs.nixlore.dev> <463032.patch.3e1a4d4ee44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463032#discussion_r2553289695
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -145,6 +149,15 @@ let
>      '';
>    };
>  
> +  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake
> +  qutlass = fetchFromGitHub {

I thought this needed more ceremony as per https://github.com/daniel-fahey/nixpkgs/blob/4d45e9d901b15422d43c7b1181e5a1ac7e1e0904/pkgs/development/python-modules/vllm/default.nix#L149-L174, but if not, would benefit from adding `# grep for GIT_TAG in the following file` above `# https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake` for future maintainers.
