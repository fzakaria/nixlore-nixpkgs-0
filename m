From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliyun-cli: 3.2.2 -> 3.2.9
Date: Mon, 29 Dec 2025 21:00:20 +0000
Message-ID: <475131.rc2651767732@nixpkgs.nixlore.dev>
In-Reply-To: <475131.patch.41cd6a394408@nixpkgs.nixlore.dev>
References: <475131@nixpkgs.nixlore.dev> <475131.patch.41cd6a394408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475131#discussion_r2651767732
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
> @@ -8,13 +8,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "aliyun";
>      repo = "aliyun-cli";
>      tag = "v${version}";
> -    hash = "sha256-MIVhESm/5UJxUyN4ZnFLmVKX+2VCBjT33dIbsae3yVA=";
> +    hash = "sha256-PZhMPz+rMviLE4lNCmyEQe53/BJtjsX2DTRDDPpWZls=";
>      fetchSubmodules = true;

Does `fetchSubmodules` require escaping the sandbox on darwin? If that's the case `__darwinAllowLocalNetworking = true;` maybe used.

But I don't see many uses of those two together in the repo. So I guess it's not the reason for failure in the sandbox..

Aren't fods supposed to have network access anyway? Ignore what I wrote above.
