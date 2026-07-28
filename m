From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.modelscope: 1.37.1 -> 1.38.1
Date: Tue, 28 Jul 2026 09:50:32 +0000
Message-ID: <546556.rc3664509114@nixpkgs.nixlore.dev>
In-Reply-To: <546556.patch.fc678451e463@nixpkgs.nixlore.dev>
References: <546556@nixpkgs.nixlore.dev> <546556.patch.fc678451e463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546556#discussion_r3664509114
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

I don't understand the phrasing of this comment, and it is too technical for a Nix expression in Nixpkgs. Why don't you discuss this with upstream?? I prefer to disable the tests rather then performing these complicated fixups.
