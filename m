From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pantheon updates 2026-10-15
Date: Sat, 17 Oct 2026 16:06:53 +0000
Message-ID: <574518.rc4303387466@nixpkgs.nixlore.dev>
In-Reply-To: <574518.rc4303360674@nixpkgs.nixlore.dev>
References: <574518@nixpkgs.nixlore.dev> <574518.rc4303360674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574518#discussion_r4303387466
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-maps/default.nix b/pkgs/desktops/pantheon/apps/elementary-maps/default.nix
> @@ -19,13 +19,13 @@
> [...]
>    pname = "elementary-maps";
> -  version = "8.1.0";
> +  version = "9.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = "maps";
> -    tag = finalAttrs.version;

Noted. Next update will replace rev with tag :)
