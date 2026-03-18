From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woomer: unbreak on aarch64-linux
Date: Wed, 18 Mar 2026 17:13:29 +0000
Message-ID: <492423.rc2955000916@nixpkgs.nixlore.dev>
In-Reply-To: <492423.rc2954666092@nixpkgs.nixlore.dev>
References: <492423@nixpkgs.nixlore.dev> <492423.rc2954666092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492423#discussion_r2955000916
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woomer/unbreak-aarch64-linux.patch b/pkgs/by-name/wo/woomer/unbreak-aarch64-linux.patch
> @@ -0,0 +1,2142 @@
> [...]
> ++        "narHash": "sha256-kDpoFwQ8GLrPiS3KL+sAwreXrph2KhdXuJzo5+vSLoo=",
> +         "owner": "NixOS",
> +         "repo": "nixpkgs",
> +-        "rev": "8c441601c43232976179eac52dde704c8bdf81ed",
> ++        "rev": "76eec3925eb9bbe193934987d3285473dbcfad50",
> +         "type": "github"
> +       },
> +       "original": {

the PR has these flake commits as the first ones, I manually removed them locally and used the `git diff` from that - hope it doesn't break anything git related (builds and works on my machine)
