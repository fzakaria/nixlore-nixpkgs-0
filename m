From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] img4tool: init at 217
Date: Fri, 01 Aug 2025 04:38:25 +0000
Message-ID: <426901.rc2246878362@nixpkgs.nixlore.dev>
In-Reply-To: <426901.patch.be94d3f8bfb1@nixpkgs.nixlore.dev>
References: <426901@nixpkgs.nixlore.dev> <426901.patch.be94d3f8bfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426901#discussion_r2246878362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgeneral/package.nix b/pkgs/by-name/li/libgeneral/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "tihmstar";
> +    repo = "libgeneral";
> +    tag = finalAttrs.version;
> +    hash = "sha256-D6S7Ha7SQvWDGwiJuKh2Y9YOsw2ytxn70ia3llKC034=";
> +    # Leave DotGit so that autoconfigure can read version from git tags
> +    leaveDotGit = true;
> +  };
> +

```suggestion

  strictDeps = true;

```
