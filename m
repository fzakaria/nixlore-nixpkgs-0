From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: 6.28.0 -> 6.29.1
Date: Fri, 11 Sep 2026 12:18:25 +0000
Message-ID: <542462.rc3989032150@nixpkgs.nixlore.dev>
In-Reply-To: <542462.patch.00c42e1c54f3@nixpkgs.nixlore.dev>
References: <542462@nixpkgs.nixlore.dev> <542462.patch.00c42e1c54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542462#discussion_r3989032150
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -16,19 +17,28 @@
>  }:
>  python3Packages.buildPythonApplication rec {
>    pname = "codechecker";
> -  version = "6.28.0";
> +  version = "6.28.2";

6.28.3 is out now, so we should probably go to that. 6.29.0 is too, but that has breaking changes, so I would reserve it for a separate commit on unstable.
