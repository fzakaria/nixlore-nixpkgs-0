From: "n0pl4c3" <n0pl4c3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.advanced-browser: init at 4.4
Date: Wed, 01 Jul 2026 11:10:23 +0000
Message-ID: <474888.rc3505356213@nixpkgs.nixlore.dev>
In-Reply-To: <474888.rc3501243019@nixpkgs.nixlore.dev>
References: <474888@nixpkgs.nixlore.dev> <474888.rc3501243019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474888#discussion_r3505356213
X-GitHub-Login: n0pl4c3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19222,6 +19222,18 @@
>      githubId = 61601147;
>      name = "basti n00b0ss";
>    };
> +  n0emis = {

Thanks a lot for catching this, seems to have been in `maintainer-list.nix` previously, was removed on `master`, but somehow remained in here after rebase. Apologies.
