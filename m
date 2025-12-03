From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-gtr: init at 2.0.0
Date: Wed, 03 Dec 2025 01:16:26 +0000
Message-ID: <466343.rc2583300686@nixpkgs.nixlore.dev>
In-Reply-To: <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
References: <466343@nixpkgs.nixlore.dev> <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466343#discussion_r2583300686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gtr/package.nix b/pkgs/by-name/gi/git-gtr/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "git-gtr";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "coderabbitai";
> +    repo = "git-worktree-runner";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
