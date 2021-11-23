From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Tue, 23 Nov 2021 18:17:27 +0000
Message-ID: <144503.rc755395750@nixpkgs.nixlore.dev>
In-Reply-To: <144503.patch.efa9f5655de2@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev> <144503.patch.efa9f5655de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#discussion_r755395750
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/add-test-version.py b/maintainers/scripts/add-test-version.py
> @@ -0,0 +1,104 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p python3 bash nixpkgs-fmt nixfmt
> +

Could you describe here what this script is for
