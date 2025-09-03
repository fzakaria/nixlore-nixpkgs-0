From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mado: init at 0.3.0
Date: Wed, 03 Sep 2025 10:11:38 +0000
Message-ID: <439569.rc2318484528@nixpkgs.nixlore.dev>
In-Reply-To: <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
References: <439569@nixpkgs.nixlore.dev> <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439569#discussion_r2318484528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "--skip=check_stdin"
> +    "--skip=check_stdin_with_file"
> +    "--skip=generate_shell_completion_invalid"
> +    "--skip=unknown_command"
> +  ];
> +
> +  meta = {
> +    description = "A fast Markdown linter written in Rust";

```suggestion
    description = "Markdown linter written in Rust";
```
Not start with the definite or an indefinite article
