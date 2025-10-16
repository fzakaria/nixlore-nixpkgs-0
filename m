From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Thu, 16 Oct 2025 21:01:54 +0000
Message-ID: <451778.rc2437459168@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2435038730@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2435038730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2437459168
X-GitHub-Login: yuannan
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

No, i mean i use my SSH key to sign my commits. I don't have to have 2 separate keys.

https://dev.to/ccoveille/git-the-complete-guide-to-sign-your-commits-with-an-ssh-key-35bg

I commit regularly and git is able to just use it automatically, I don't see why this shouldn't be supported.

It's less common, but a valid configuration.
