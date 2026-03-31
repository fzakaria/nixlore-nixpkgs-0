From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/authelia: add default instance support
Date: Tue, 31 Mar 2026 17:54:15 +0000
Message-ID: <504928.rc3017430492@nixpkgs.nixlore.dev>
In-Reply-To: <504928.patch.2cb7afd6e45e@nixpkgs.nixlore.dev>
References: <504928@nixpkgs.nixlore.dev> <504928.patch.2cb7afd6e45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504928#discussion_r3017430492
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5388,6 +5388,12 @@
>      name = "Simon Hauser";
>      githubId = 15233006;
>    };
> +  connor-grady = {

Not sure if you wanted to add yourself as a maintainer for the authelia module or if you just added yourself for making this PR.

If the former, `meta.maintainers` in the module should also be modified (as per the [maintainers README](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)).
If the later, you do not need to (and probably should not) add yourself as a maintainer to submit a pull request.
