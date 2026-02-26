From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.11.1 -> 0.12.0
Date: Thu, 26 Feb 2026 23:22:58 +0000
Message-ID: <492266.rc2861781745@nixpkgs.nixlore.dev>
In-Reply-To: <492266.patch.daf841152873@nixpkgs.nixlore.dev>
References: <492266@nixpkgs.nixlore.dev> <492266.patch.daf841152873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492266#discussion_r2861781745
X-GitHub-Login: NickCao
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

Should be in nativeCheckInputs?
