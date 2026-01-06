From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.atopile: skip failing test, cleanup
Date: Tue, 06 Jan 2026 15:53:15 +0000
Message-ID: <477314.rc2665398423@nixpkgs.nixlore.dev>
In-Reply-To: <477314.rc2664218051@nixpkgs.nixlore.dev>
References: <477314@nixpkgs.nixlore.dev> <477314.rc2664218051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477314#discussion_r2665398423
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -143,7 +144,9 @@ buildPythonPackage rec {
>      pytest-datafiles
>      pytest-timeout
>      hypothesis
> +    versionCheckHook
>    ];
> +  versionCheckProgramArg = "--version";

> Aside: it's helpful to say _why_ you're requesting/suggesting/discussing a change. In this case `--version` is effectively the default value.

I agree. See:

- https://github.com/NixOS/nixpkgs/pull/463218
- https://nixpkgs-tracker.ocfox.me/?pr=463218
