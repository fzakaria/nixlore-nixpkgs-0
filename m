From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: extend documentation on package maintenance
Date: Thu, 11 Dec 2025 17:37:31 +0000
Message-ID: <469653.rc2611481509@nixpkgs.nixlore.dev>
In-Reply-To: <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
References: <469653@nixpkgs.nixlore.dev> <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469653#discussion_r2611481509
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
> @@ -16,27 +16,116 @@ version skew policy.
> [...]
> +}
> +```
> +
> +> [!NOTE]
> +> Remember to add "Not-cherry-picked-because: <reason>" in the commit message for commits on stable
> +> that are not cherry picked.
> 
> -Approximately every 4 months a minor RKE2 version reaches EOL. EOL versions should be removed from

I think t might be a good idea to maybe leave at least this line in as a Note maybe? That way everyone can look back at the time-frames and maybe it helps identifying versions that EOL.
What do you think?
