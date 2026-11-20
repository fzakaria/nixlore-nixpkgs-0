From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: 0.3.3 -> 0.3.4
Date: Fri, 20 Nov 2026 11:19:35 +0000
Message-ID: <590780.rc4641803850@nixpkgs.nixlore.dev>
In-Reply-To: <590780.rc4641677648@nixpkgs.nixlore.dev>
References: <590780@nixpkgs.nixlore.dev> <590780.rc4641677648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590780#discussion_r4641803850
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
> @@ -58,15 +60,14 @@ in
> [...]
>    strictDeps = true;
>  
> -  src = fetchFromCodeberg {
> -    owner = "arpadbuermen";
> -    repo = "VACASK";
> -    tag = "_${finalAttrs.version}";
> -    hash = "sha256-eU3SuJPqxqc8QO5k4Jb/9zc8V2JQ1VP1bPEoJ6KCi/c=";
> +  src = fetchgit {

https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/44714812678/job/136215468211#step:6:4215

git clone with codeberg works whereas fetching a release tarball doesn't.
