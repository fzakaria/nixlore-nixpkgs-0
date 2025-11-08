From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oatpp: fix standard install directory
Date: Sat, 08 Nov 2025 07:54:35 +0000
Message-ID: <458851.rc2506368292@nixpkgs.nixlore.dev>
In-Reply-To: <458851.patch.511bf43060fc@nixpkgs.nixlore.dev>
References: <458851@nixpkgs.nixlore.dev> <458851.patch.511bf43060fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458851#discussion_r2506368292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14336,6 +14325,12 @@
>      githubId = 182024;
>      name = "Lars Rasmusson";
>    };
> +  larszauberer = {

Please use a different commit `maintainers: add larszauberer` before the fix
