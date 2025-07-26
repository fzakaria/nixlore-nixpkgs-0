From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Sat, 26 Jul 2025 21:44:36 +0000
Message-ID: <428353.rc2233287968@nixpkgs.nixlore.dev>
In-Reply-To: <428353.patch.cff34b636254@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev> <428353.patch.cff34b636254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#discussion_r2233287968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-bigscreen/default.nix b/pkgs/kde/plasma/plasma-bigscreen/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  plasma-workspace,
> +  qtmultimedia,
> +}:
> +mkKdeDerivation {
> +  pname = "plasma-bigscreen";
> +  version = "unstable-2025-07-25";
> +
> +  src = fetchgit {

We should use fetchFromGitLab here
