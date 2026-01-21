From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Wed, 21 Jan 2026 16:23:41 +0000
Message-ID: <466747.rc2713339887@nixpkgs.nixlore.dev>
In-Reply-To: <466747.r3688163700@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.r3688163700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2713339887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/package.nix b/pkgs/by-name/qb/qbit_manage/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  fetchFromGitHub,
> +  python3Packages,
> +  runCommand,
> +  nix-update-script,
> +  qbit_manage,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "qbit_manage";

```suggestion
  pname = "qbit-manage";
```
