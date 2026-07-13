From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Mon, 13 Jul 2026 04:10:09 +0000
Message-ID: <541182.rc3567986881@nixpkgs.nixlore.dev>
In-Reply-To: <541182.rc3567164967@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev> <541182.rc3567164967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#discussion_r3567986881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
> @@ -22,6 +22,7 @@
>    libxrender,
>    python3,
>    withXorg ? true,
> +  withQuartz ? false,

But then this will cause a merge conflict.
