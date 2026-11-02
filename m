From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE.md: add location of release notes
Date: Mon, 02 Nov 2026 00:46:55 +0000
Message-ID: <582013.rc4438060965@nixpkgs.nixlore.dev>
In-Reply-To: <582013.rc4437943584@nixpkgs.nixlore.dev>
References: <582013@nixpkgs.nixlore.dev> <582013.rc4437943584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582013#discussion_r4438060965
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -42,3 +42,5 @@ However, please do not remove the template, even when nothing is checked!
>  [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
>  [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
>  [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
> +[doc/release-notes/]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/
> +[nixos/doc/manual/release-notes/]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/

huh, yeah, github really has a weird way to handle directories. 
Would've expected them to end in / but you're correct.

Fixed that.
