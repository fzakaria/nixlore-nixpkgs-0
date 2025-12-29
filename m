From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: 0.203.1 -> 1.7.2
Date: Mon, 29 Dec 2025 18:48:26 +0000
Message-ID: <474280.rc2651552418@nixpkgs.nixlore.dev>
In-Reply-To: <474280.rc2651463060@nixpkgs.nixlore.dev>
References: <474280@nixpkgs.nixlore.dev> <474280.rc2651463060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474280#discussion_r2651552418
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -372,16 +412,41 @@ buildPythonPackage rec {
> [...]
> +    # Not work with nixpkgs-review
> +    "test_concurrent_ainvoke_calls"
>    ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    pytest-asyncio
> +    pytest-timeout

same
