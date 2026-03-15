From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Sun, 15 Mar 2026 21:06:27 +0000
Message-ID: <497160.rc2937352584@nixpkgs.nixlore.dev>
In-Reply-To: <497160.patch.a053f0a80a3d@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev> <497160.patch.a053f0a80a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#discussion_r2937352584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
> @@ -30,6 +32,8 @@ buildPythonPackage rec {
>      httpx
>      tqdm
>      urllib3
> +    packaging
> +    pyyaml

pyyaml is a testing only dependency. https://github.com/sckott/habanero/blob/88ec3d1df5c50e5658461f96f175e864c04f6ae7/pyproject.toml#L74
