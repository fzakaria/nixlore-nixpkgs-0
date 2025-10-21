From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Tue, 21 Oct 2025 14:16:31 +0000
Message-ID: <453872.rc2448523980@nixpkgs.nixlore.dev>
In-Reply-To: <453872.rc2445404493@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev> <453872.rc2445404493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#discussion_r2448523980
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +with python3Packages;
> +buildPythonApplication rec {

> No, `rec` is the way to do this:
> 
> ```
> % rg -l 'buildPythonApplication rec'|wc -l
> 1326
> ```

oh sorry, I didn't notice it's a python package.
