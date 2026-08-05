From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 08:44:22 +0000
Message-ID: <547171.rc3719186643@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3719186643
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
> @@ -0,0 +1,269 @@
> [...]
> +
> +### Garbage collection
> +
> +The user might remove generators from their configuration, yet the respective secrets will still exist on disk. The CLI offers the `collect-garbage` command for handling this exact scenario. In order to support garbage collection, a backend must provide the `list` and `delete` scripts.
> +
> +The `delete` script is given a generator and a file name as an argument, and must delete the given file (you might notice a theme here).
> +
> +The `list` argument must print (to standard out) a list of every file it currently finds on disk (or in the cloud, or wherever the secrets are stored). The format of the output goes as follows: every line contains a space separated list where the first element is the generator name, and the second element is the file name.

maybe an example output would be helpful here as well, since it's a spec that the implementer has to follow closely :)
