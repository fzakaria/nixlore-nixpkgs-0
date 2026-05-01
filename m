From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirsearch: fix changelog url
Date: Fri, 01 May 2026 14:04:59 +0000
Message-ID: <515003.rc3173469617@nixpkgs.nixlore.dev>
In-Reply-To: <515003.rc3172271215@nixpkgs.nixlore.dev>
References: <515003@nixpkgs.nixlore.dev> <515003.rc3172271215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515003#discussion_r3173469617
X-GitHub-Login: bjornfor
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

I would say remove that hunk, since it has nothing to do with "fix changelog url"?
