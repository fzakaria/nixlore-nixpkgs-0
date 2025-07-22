From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Tue, 22 Jul 2025 19:10:07 +0000
Message-ID: <427168.rc2223606523@nixpkgs.nixlore.dev>
In-Reply-To: <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2223606523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "cortex-tools";
> +  version = "0.11.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "grafana";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "cortex-tools";
```
This is a pattern we no longer want to do because it is error prone.
