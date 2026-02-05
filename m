From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-pkgs: init at 0.11.0
Date: Thu, 05 Feb 2026 18:19:32 +0000
Message-ID: <478226.rc2770515164@nixpkgs.nixlore.dev>
In-Reply-To: <478226.rc2770239973@nixpkgs.nixlore.dev>
References: <478226@nixpkgs.nixlore.dev> <478226.rc2770239973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478226#discussion_r2770515164
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --fish <($out/bin/git-pkgs completion fish) \
> +      --zsh <($out/bin/git-pkgs completion zsh)
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/git-pkgs/git-pkgs";
> +    description = "Git subcommand for analyzing package/dependency usage in git repositories over time";
> +    license = lib.licenses.agpl3Only;

Updated. I missed this because the original repository was using AGPL3
