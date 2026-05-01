From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirsearch: fix changelog url
Date: Fri, 01 May 2026 14:06:46 +0000
Message-ID: <515003.rc3173476141@nixpkgs.nixlore.dev>
In-Reply-To: <515003.rc3172271215@nixpkgs.nixlore.dev>
References: <515003@nixpkgs.nixlore.dev> <515003.rc3172271215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515003#discussion_r3173476141
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "maurosoria";
>      repo = "dirsearch";
> -    rev = "v${version}";
> +    tag = "v${version}";

I suggest splitting the commit so each change belongs in its own logical unit.
