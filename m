From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: 0.7.91 -> 0.8.1
Date: Tue, 03 Nov 2026 14:31:38 +0000
Message-ID: <571555.rc4456058826@nixpkgs.nixlore.dev>
In-Reply-To: <571555.rc4455845862@nixpkgs.nixlore.dev>
References: <571555@nixpkgs.nixlore.dev> <571555.rc4455845862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571555#discussion_r4456058826
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltrace/package.nix b/pkgs/by-name/lt/ltrace/package.nix
> @@ -1,53 +1,29 @@
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "ltrace";
> -  version = "0.7.91";
> +  version = "0.8.1";
>  
> -  src = fetchurl {
> -    url = "https://src.fedoraproject.org/repo/pkgs/ltrace/ltrace-0.7.91.tar.bz2/9db3bdee7cf3e11c87d8cc7673d4d25b/ltrace-0.7.91.tar.bz2";

ltrace has a whole bunch of bugs, and didn’t have a GitLab. Recently the creator made a GitLab repo and applied all of those patches.
