From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvmfs: init at 2.13.3
Date: Fri, 29 May 2026 20:43:24 +0000
Message-ID: <519473.rc3326827027@nixpkgs.nixlore.dev>
In-Reply-To: <519473.patch.81f081681fc2@nixpkgs.nixlore.dev>
References: <519473@nixpkgs.nixlore.dev> <519473.patch.81f081681fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519473#discussion_r3326827027
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cvmfs/package.nix b/pkgs/by-name/cv/cvmfs/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "cvmfs";
> +    repo = "cvmfs";
> +    rev = "cvmfs-${version}";

```suggestion
    tag = "cvmfs-${version}";
```
