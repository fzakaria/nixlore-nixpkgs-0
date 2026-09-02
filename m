From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:14:18 +0000
Message-ID: <558890.rc3917738012@nixpkgs.nixlore.dev>
In-Reply-To: <558890.rc3911568168@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.rc3911568168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917738012
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1,23 +1,17 @@
>  lib: self: super:
> -

Even if the new format is valid, `nixfmt` will not show an error. But I think we should not include style changes that are not related to this PR.
It is better to make only the necessary changes first, and then run the formatter.
