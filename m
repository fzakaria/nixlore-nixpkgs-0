From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Sun, 19 Oct 2025 23:56:00 +0000
Message-ID: <453352.rc2443562136@nixpkgs.nixlore.dev>
In-Reply-To: <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev> <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#discussion_r2443562136
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "toiletbril";
> +    repo = "dedoc";
> +    tag = finalAttrs.version;
> +    hash = "sha256-edMq/UIHMRHgvML7iv0AhnU+z/4RYlTeKCcV+EhBels=";
> +  };

It looks like upstream hadn't made a tag for the release.
```suggestion
  version = "0.2.8"; # When upstream releases a new version, update below to tag = ...

  src = fetchFromGitHub {
    owner = "toiletbril";
    repo = "dedoc";
    rev = "1a889de59d642f6b82036b21d0f0f058d8acf9cc";
    hash = "sha256-NCXsinihB/86SgRzER7UfQ6ZbpmyuJowo7fi84PYGfE=";
  };
```
