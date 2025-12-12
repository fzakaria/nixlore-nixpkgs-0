From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: extend documentation on package maintenance
Date: Fri, 12 Dec 2025 17:05:24 +0000
Message-ID: <469653.rc2614971784@nixpkgs.nixlore.dev>
In-Reply-To: <469653.rc2611481509@nixpkgs.nixlore.dev>
References: <469653@nixpkgs.nixlore.dev> <469653.rc2611481509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469653#discussion_r2614971784
X-GitHub-Login: maevii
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

@stefan-bordei I feel like the link to https://kubernetes.io/releases/patch-releases/#non-active-branch-history should cover this, but it also wouldn't hurt to mention.
