From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:42:24 +0000
Message-ID: <487046.rc3343252334@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3343135732@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3343135732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343252334
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +
> +    echo
> +    echo "Running"
> +    echo "pnpm run ${pnpmWorkspacesArray[@]/#/--filter} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[@]}"
> +    echo
> +
> +    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then

Good catch, though I also would appreciate you filter down the LLM nonsense as it makes me not want to read anything you write. As if you don't write it, why should I read it.
