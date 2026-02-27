From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.11.1 -> 0.12.0
Date: Fri, 27 Feb 2026 15:40:34 +0000
Message-ID: <492266.rc2864946995@nixpkgs.nixlore.dev>
In-Reply-To: <492266.rc2861781745@nixpkgs.nixlore.dev>
References: <492266@nixpkgs.nixlore.dev> <492266.rc2861781745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492266#discussion_r2864946995
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
> @@ -4,27 +4,40 @@
> [...]
> +  checkFlags = [
> +    # requires a git repository
> +    "-skip=TestRepoFromPath_Worktree"
> +  ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    writableTmpDirAsHomeHook

ope, yup. Thanks for the heads up :) I've pushed the correction.
