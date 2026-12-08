From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Tue, 08 Dec 2026 18:28:19 +0000
Message-ID: <599003.rc4845654131@nixpkgs.nixlore.dev>
In-Reply-To: <599003.rc4845509440@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev> <599003.rc4845509440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#discussion_r4845654131
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -51,7 +50,6 @@ buildPythonPackage (finalAttrs: {
>      narwhals
>      nh3
>      packaging
> -    pandas

Other dependencies from the "recommended" aren’t included (jupyterlab, matplotlib, plotly, …)

I removed it because the 1.11 release notes states that it is no longer a required dependency.

>  came up as needed when building and testing.

Is it ? For manual package testing we can add pandas manually, can’t we ?

I can put it back but I don’t really see a reason to do so.
