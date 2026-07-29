From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.modelscope: 1.37.1 -> 1.38.1
Date: Wed, 29 Jul 2026 13:23:43 +0000
Message-ID: <546556.rc3674653969@nixpkgs.nixlore.dev>
In-Reply-To: <546556.rc3664509114@nixpkgs.nixlore.dev>
References: <546556@nixpkgs.nixlore.dev> <546556.rc3664509114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546556#discussion_r3674653969
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modelscope-hub/default.nix b/pkgs/development/python-modules/modelscope-hub/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    filelock
> +    requests
> +    tqdm
> +    urllib3
> +  ];
> +
> +  # astimezone() returns new object, test asserts identity (is) which always fails
> +  # deploy_mcp passes payload=None as kwarg, test expects call without kwargs

@kyehn you have no idea how severe this is to ignore my comments and mark review conversations as resolved. The fact you use AI hyphens makes me pretty sure you are using an agentic AI to solve this PR.
