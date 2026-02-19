From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.requests-hardened: init at 1.2.0
Date: Thu, 19 Feb 2026 20:14:33 +0000
Message-ID: <490605.rc2829946240@nixpkgs.nixlore.dev>
In-Reply-To: <490605.rc2826551864@nixpkgs.nixlore.dev>
References: <490605@nixpkgs.nixlore.dev> <490605.rc2826551864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490605#discussion_r2829946240
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
> @@ -12,14 +12,14 @@
> [...]
> -  version = "2.7.9";
> +  version = "2.7.9-unstable-2024-11-16";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "qwj";
>      repo = "python-proxy";
> -    rev = "7fccf8dd62204f34b0aa3a70fc568fd6ddff7728";

Fixed the pinned version and it still builds.
