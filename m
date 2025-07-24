From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: adopt package
Date: Thu, 24 Jul 2025 09:17:57 +0000
Message-ID: <427926.rc2227949829@nixpkgs.nixlore.dev>
In-Reply-To: <427926.patch.44b853f7ecba@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev> <427926.patch.44b853f7ecba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926#discussion_r2227949829
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
> @@ -20,24 +19,28 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace \
> -      sbr/arglist.c \
> -      uip/mhbuildsbr.c \
> -      uip/whatnowsbr.c \
> -      uip/slocal.c \
> -      --replace-fail '"/bin/sh"' '"${runtimeShell}"'
> +  postPatch =

Doesn't seem like anything changed here except for comments. Don't know if that's necessary.
