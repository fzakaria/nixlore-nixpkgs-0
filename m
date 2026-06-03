From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scp: migrate to pyproject
Date: Wed, 03 Jun 2026 12:09:56 +0000
Message-ID: <527468.rc3348309088@nixpkgs.nixlore.dev>
In-Reply-To: <527468.patch.110f589c7ada@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev> <527468.patch.110f589c7ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468#discussion_r3348309088
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
> @@ -30,7 +33,8 @@ buildPythonPackage rec {
>    meta = {
>      homepage = "https://github.com/jbardin/scp.py";
>      description = "SCP module for paramiko";
> +    changelog = "https://github.com/jbardin/scp.py/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/jbardin/scp.py/blob/v${finalAttrs.version}/CHANGELOG.md";
```
