From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 18:35:32 +0000
Message-ID: <522004.rc3268695924@nixpkgs.nixlore.dev>
In-Reply-To: <522004.rc3268669824@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev> <522004.rc3268669824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#discussion_r3268695924
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -30482,6 +30482,12 @@
> [...]
>      name = "Yannik Sander";
>    };
> +  ysnt-yes = {
> +     name = "Yes";
> +     github = "ysnt-yes";
> +     githubId = 85800291;
> +     email = "yes@ysnt.live";
> +   };

It should be in the maintainer commit.
Otherwise we're making two changes to one file in two unrelated commits
