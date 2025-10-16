From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Thu, 16 Oct 2025 18:06:15 +0000
Message-ID: <451778.rc2436971719@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2435038730@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2435038730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2436971719
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28668,6 +28668,13 @@
> [...]
>      name = "Yannik Sander";
>    };
> +  yuannan = {
> +    email = "Brandon@Emergence.Ltd";
> +    github = "yuannan";
> +    githubId = 8006928;
> +    name = "Yuannan (Brandon) Lin";
> +    keys = [ { fingerprint = "7587 6BA4 8C27 04FD AB9E A5B2 DC3C 66F2 BB0C 695A"; } ];

Sorry, I didn't mean to confuse you.  As far as I understand, the maintainer list should only have GPG fingerprints, like you had it before.  But it is not necessary to specify a key in the list at all, and you could still sign your commits using either signature format.

> This is the SSH key in GPG format.

Do you mean that you are using a GPG subkey as your SSH key?  If so, is your GPG key on a public keyserver?

Here is the suggested way to verify fingerprints in the maintainer list: https://github.com/NixOS/nixpkgs/blob/328f4a49c03e8439962fa205aeec93ef8561fb23/maintainers/README.md#individual-maintainer-list
