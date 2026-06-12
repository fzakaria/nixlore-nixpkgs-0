From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:31:13 +0000
Message-ID: <530947.rc3404796153@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401428861@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401428861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404796153
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +        command = lib.getExe pkgs.actionlint;
> +        includes = [
> +          ".github/workflows/*.yml"
> +          ".github/workflows/*.yaml"
> +          ".gitea/workflows/*.yml"
> +          ".gitea/workflows/*.yaml"
> +          ".forgejo/workflows/*.yml"
> +          ".forgejo/workflows/*.yaml"

Agreed, we don't need the non-github paths here.

```suggestion
```
