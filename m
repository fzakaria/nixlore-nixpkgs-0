From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Fri, 09 Oct 2026 22:57:03 +0000
Message-ID: <572279.rc4235234458@nixpkgs.nixlore.dev>
In-Reply-To: <572279.patch.5dd1b3db41a8@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.patch.5dd1b3db41a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4235234458
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -1,41 +1,79 @@
> [...]
> +    "--skip"
> +    "cases::intercept_posix::execvp_interception"
> +    "--skip"
> +    "cases::intercept_posix::execvpe_interception"
> +    "--skip"
> +    "cases::intercept_posix::posix_spawnp_interception"
> +
> +    # sandbox /bin/sh is static busybox, LD_PRELOAD can't see its children

"static busybox" meaning it's statically linked? What does LD_PRELOAD not being able to see its children mean? Isn't LD_PRELOADd an env variable?
