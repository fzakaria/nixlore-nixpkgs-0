From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-icon-theme: 2025-02-10 -> 2025-08-02
Date: Fri, 01 Aug 2025 21:37:50 +0000
Message-ID: <429429.rc2248909277@nixpkgs.nixlore.dev>
In-Reply-To: <429429.rc2247260072@nixpkgs.nixlore.dev>
References: <429429@nixpkgs.nixlore.dev> <429429.rc2247260072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429429#discussion_r2248909277
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitesur-icon-theme/package.nix b/pkgs/by-name/wh/whitesur-icon-theme/package.nix
> @@ -32,7 +32,7 @@ lib.checkListOfEnum "${pname}: theme variants"
>    stdenvNoCC.mkDerivation
>    rec {
>      inherit pname;
> -    version = "2025-02-10";
> +    version = "2025-07-29";

Funny enough, `nix-build -A whitesur-icon-theme` did not complain about anything and just built the package as expected. I wonder why that is...
