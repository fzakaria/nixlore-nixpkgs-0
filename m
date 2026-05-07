From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 06:44:36 +0000
Message-ID: <517531.rc3199404769@nixpkgs.nixlore.dev>
In-Reply-To: <517531.rc3199300878@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev> <517531.rc3199300878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531#discussion_r3199404769
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule {
> +  pname = "z13ctl";
> +  version = "1.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "dahui";
> +    repo = "z13ctl";
> +    rev = "v1.1.6";

The project seems to have a makefile in which they set all the flags for the compiler. I don't know if you should just use the makefile or still use buildGoModule but set all the flags (and other things from makefile?) manually
