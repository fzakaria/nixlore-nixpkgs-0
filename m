From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: fix handles
Date: Fri, 09 Jan 2026 22:47:45 +0000
Message-ID: <478003.rc2677832364@nixpkgs.nixlore.dev>
In-Reply-To: <478003.rc2673372368@nixpkgs.nixlore.dev>
References: <478003@nixpkgs.nixlore.dev> <478003.rc2673372368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478003#discussion_r2677832364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25089,6 +24965,12 @@
>      github = "stasjok";
>      githubId = 1353637;
>    };
> +  staticdev = {

Normally we only accept maintainers in the PR where they are being used.
