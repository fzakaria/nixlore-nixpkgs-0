From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pyml: fix hash mismatch error
Date: Thu, 18 Dec 2025 09:56:49 +0000
Message-ID: <471233.rc2630354605@nixpkgs.nixlore.dev>
In-Reply-To: <471233.patch.e2e1dda394ac@nixpkgs.nixlore.dev>
References: <471233@nixpkgs.nixlore.dev> <471233.patch.e2e1dda394ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471233#discussion_r2630354605
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
> @@ -15,7 +15,7 @@ buildDunePackage rec {
>      owner = "thierry-martinez";
>      repo = "pyml";
>      rev = version;

```suggestion
    tag = version;
```
