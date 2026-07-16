From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mwclient: 0.11.0 -> 0.11.0-unstable-2026-04-08 (and adopt)
Date: Thu, 16 Jul 2026 23:08:20 +0000
Message-ID: <542741.rc3599419845@nixpkgs.nixlore.dev>
In-Reply-To: <542741.rc3599396938@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev> <542741.rc3599396938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741#discussion_r3599419845
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
> @@ -36,12 +36,19 @@ buildPythonPackage rec {
>      responses
>    ];
>  
> +  # Ugly hack to work around upstream still using pkg_resources.

I'll do unstable version as [it](https://github.com/mwclient/mwclient/commit/96ca94a17328d5ee3e3ffbe74b5f0d49fd9cb7f6.patch) doesn't apply cleanly.
