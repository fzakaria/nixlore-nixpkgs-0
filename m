From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: 6.28.0 -> 6.29.1
Date: Tue, 06 Oct 2026 13:19:01 +0000
Message-ID: <542462.rc4195747243@nixpkgs.nixlore.dev>
In-Reply-To: <542462.rc3989032150@nixpkgs.nixlore.dev>
References: <542462@nixpkgs.nixlore.dev> <542462.rc3989032150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542462#discussion_r4195747243
X-GitHub-Login: felixsinger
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

The unstable branch is synced with master frequently. So it's fine for 6.29.1 to go on the master branch, but we should create a separate commit for 26.05 branch.
