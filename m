From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.panel: 1.9.4 -> 1.10.0
Date: Wed, 04 Nov 2026 19:38:04 +0000
Message-ID: <582341.rc4472394976@nixpkgs.nixlore.dev>
In-Reply-To: <582341.patch.c6add402d21c@nixpkgs.nixlore.dev>
References: <582341@nixpkgs.nixlore.dev> <582341.patch.c6add402d21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582341#discussion_r4472394976
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5127,6 +5143,14 @@
> [...]
> +  charmoniumQ = {
> +    name = "Samuel Grayson";
> +    github = "charmoniumQ";
> +    githubId = 928570;
> +     email = "sam+nixpkgs@samgrayson.me";
> +     matrix = "@sam:samgrayson.me";
> +     keys = [ { fingerprint = "FEF8 61C6 8EC9 08FF 3993  C9F7 41E8 F106 AF3C 2FC6"; } ];
> +   };

And you must run nixfmt or treefmt to format this file, (see [the ci log](https://github.com/NixOS/nixpkgs/actions/runs/41889408533/job/126782979050?pr=582341#step:4:480))
