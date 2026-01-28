From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.throttler: 1.2.2. -> 1.2.3 (python 3.14)
Date: Wed, 28 Jan 2026 01:39:19 +0000
Message-ID: <484099.rc2734501423@nixpkgs.nixlore.dev>
In-Reply-To: <484099.rc2733811253@nixpkgs.nixlore.dev>
References: <484099@nixpkgs.nixlore.dev> <484099.rc2733811253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484099#discussion_r2734501423
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
> @@ -4,19 +4,20 @@
>    fetchFromGitHub,
>    pytestCheckHook,
>    pytest-asyncio,
> +  pythonAtLeast,

Indeed. Removed.
