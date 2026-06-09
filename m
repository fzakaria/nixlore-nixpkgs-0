From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: update pinned; ci/update-pinned.sh: 2 misc improvements
Date: Tue, 09 Jun 2026 01:50:33 +0000
Message-ID: <529691.rc3377354258@nixpkgs.nixlore.dev>
In-Reply-To: <529691.rc3376976565@nixpkgs.nixlore.dev>
References: <529691@nixpkgs.nixlore.dev> <529691.rc3376976565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529691#discussion_r3377354258
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/update-pinned.sh b/ci/update-pinned.sh
> @@ -1,8 +1,9 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p npins
> +#!nix-shell -i bash -p npins -I nixpkgs=../

I think we would want to build npins from master, though, so that the schema is up-to-date with the npins version that will become pinned?
