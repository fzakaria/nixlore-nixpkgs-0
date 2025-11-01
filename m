From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:48:06 +0000
Message-ID: <455919.rc2483793458@nixpkgs.nixlore.dev>
In-Reply-To: <455919.rc2483787175@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.rc2483787175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483793458
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -13,16 +14,27 @@
> [...]
>    pname = "surge-XT";
>    version = "1.3.4";
>  
>    src = fetchFromGitHub {
>      owner = "surge-synthesizer";
>      repo = "surge";
> -    tag = "release_xt_${version}";
> +    tag = "${rev-prefix}${version}";

~~Thanks for the review, learnt a lot from it. Why is this unnecessary? Tags for `Surge XT` are prefixed to differentiate them from `Surge` versions. Am I missing something? :)~~
