From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 10 Mar 2026 15:27:59 +0000
Message-ID: <479404.rc2912589548@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2908184245@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2908184245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2912589548
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miltertest/default.nix b/pkgs/development/python-modules/miltertest/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "miltertest";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "flowerysong";
> +    repo = "miltertest";
> +    tag = "v1.0.0";

Good catch 🤦‍♂️ 

Done.
