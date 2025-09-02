From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mado: init at 0.3.0
Date: Tue, 02 Sep 2025 16:16:56 +0000
Message-ID: <439569.rc2316578410@nixpkgs.nixlore.dev>
In-Reply-To: <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
References: <439569@nixpkgs.nixlore.dev> <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439569#discussion_r2316578410
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # seem to be slightly broken inside of the build sandbox
> +    "--skip=check_empty_stdin_with_file"
> +    "--skip=check_stdin"
> +    "--skip=check_stdin_with_file"
> +    "--skip=generate_shell_completion_invalid"
> +    "--skip=unknown_command"
> +  ];
> +

Could you add a postInstall that install the shell completions as well?
