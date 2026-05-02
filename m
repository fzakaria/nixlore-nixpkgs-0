From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pytest-assume: init at 2.4.3
Date: Sat, 02 May 2026 09:07:20 +0000
Message-ID: <486120.rc3176429005@nixpkgs.nixlore.dev>
In-Reply-To: <486120.rc2752245347@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev> <486120.rc2752245347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120#discussion_r3176429005
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-assume/default.nix b/pkgs/development/python-modules/pytest-assume/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "pytest-assume";
> +  version = "2.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "astraw38";
> +    repo = "pytest-assume";
> +    rev = "2b0efaa108c92f3ec2514a8fb7816035ed7e3589";

This can happen but it's not very common. Most upstream projects play by the "unwritten rules" :wink: 

Bots often go for the tags when checking for new releases.
