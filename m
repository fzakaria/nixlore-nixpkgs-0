From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Sat, 22 Nov 2025 19:33:15 +0000
Message-ID: <463237.rc2553318608@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3496918951@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3496918951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2553318608
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  pname = "projtlauncher-unwrapped";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Project-Tick";
> +    repo = "ProjT-Launcher";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-wTyhOHNaxfrBNTa9cqK8oA4Nw5Rj8lPONjOrkSYwVjM=";

```suggestion
    hash = "sha256-wTyhOHNaxfrBNTa9cqK8oA4Nw5Rj8lPONjOrkSYwVjM=";
```

Please use hash instead of sha256.
