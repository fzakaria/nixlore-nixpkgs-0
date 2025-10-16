From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.5.0 -> 2.6.0
Date: Thu, 16 Oct 2025 16:06:54 +0000
Message-ID: <450036.rc2436598998@nixpkgs.nixlore.dev>
In-Reply-To: <450036.rc2436025970@nixpkgs.nixlore.dev>
References: <450036@nixpkgs.nixlore.dev> <450036.rc2436025970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450036#discussion_r2436598998
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -21,28 +21,16 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "apache";
>      repo = "buildstream";
>      tag = version;
> -    hash = "sha256-/kGmAHx10//iVeqLXwcIWNI9FGIi0LlNJW+s6v0yU3Q=";
> +    hash = "sha256-gEGAiywNJkAA3Nika3M74999uy7ORx8evdfitn/teic=";

No, this is because the old hash makes nix reuse a content you previously had
