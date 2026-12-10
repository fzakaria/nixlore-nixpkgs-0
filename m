From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypaint: 2.0.1 -> 2.0.1-unstable-2026-09-13
Date: Thu, 10 Dec 2026 13:44:05 +0000
Message-ID: <598533.rc4873240466@nixpkgs.nixlore.dev>
In-Reply-To: <598533.rc4872031902@nixpkgs.nixlore.dev>
References: <598533@nixpkgs.nixlore.dev> <598533.rc4872031902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598533#discussion_r4873240466
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
> @@ -29,74 +29,25 @@ let
> [...]
>    pyproject = false;
>  
>    src = fetchFromGitHub {
>      owner = "mypaint";
>      repo = "mypaint";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-rVKcxzWZRLcuxK8xRyRgvitXAh4uOEyqHswLeTdA2Mk=";
> +    rev = "fb6f7d6b12238d125294496b105f5f36e658bc61";

Future patches should continue to get backported as soon as they are merged to master. I have permissions to merge backports at least.
