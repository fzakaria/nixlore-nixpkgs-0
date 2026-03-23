From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radios: relax pycountry version constraint
Date: Mon, 23 Mar 2026 17:42:15 +0000
Message-ID: <502729.rc2976576284@nixpkgs.nixlore.dev>
In-Reply-To: <502729.rc2976567746@nixpkgs.nixlore.dev>
References: <502729@nixpkgs.nixlore.dev> <502729.rc2976567746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502729#discussion_r2976576284
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
> @@ -3,6 +3,7 @@
>    buildPythonPackage,
>    fetchFromGitHub,
>    poetry-core,
> +  pythonRelaxDepsHook,

It is actually removed in the latest iteration (it's what the force push did) but GitHub is showing "Processing updates" for me.

Let me see if a rebase helps.

EDIT: Yes, that worked!
