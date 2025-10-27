From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcx: 2025.10.11 -> 2025.10.27
Date: Mon, 27 Oct 2025 16:40:51 +0000
Message-ID: <456168.rc2466353519@nixpkgs.nixlore.dev>
In-Reply-To: <456168.rc2466260641@nixpkgs.nixlore.dev>
References: <456168@nixpkgs.nixlore.dev> <456168.rc2466260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456168#discussion_r2466353519
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23877,6 +23877,7 @@
>      githubId = 49711232;
>      github = "ShyAssassin";
>      email = "ShyAssassin@assassin.dev";
> +    keys = [ { fingerprint = "370E 8296 12AF D0E1 9A1A  88F6 AA81 2447 4716 E56D"; } ];

looking through the [git history](https://github.com/NixOS/nixpkgs/commits/master/maintainers/maintainer-list.nix) for `maintainer-list.nix` i saw that it is fairly common for maintainer-list updates to be bundled together with other things, but if needed i can split this into two PRs.
