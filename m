From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Fri, 17 Oct 2025 09:30:43 +0000
Message-ID: <451778.rc2439017649@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2435038730@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2435038730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2439017649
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

Thanks for clarifying, but it's still not clear to me how you obtained the provided fingerprint ("7587 6BA4 8C27 04FD AB9E A5B2 DC3C 66F2 BB0C 695A") from your SSH key.  Could you please explain?

Please remove this line, as the current format of the maintainer list in my understanding only records the fingerprint of GPG keys.  The optional fingerprint field was added to the maintainer list at a time where using SSH keys to sign commits was not yet implemented in git.  If you think the format should be adapted to include fingerprints for other key types, you might consider opening an issue for that if there is not one already.

The fingerprints recorded in the maintainer list are for [informational purposes](https://github.com/NixOS/nixpkgs/blob/3d7ac720263389879f9ec16a323c5ca339bcae7f/maintainers/maintainer-list.nix#L50).  You can and should keep signing your commits with your SSH key, which many other contributors also do.
