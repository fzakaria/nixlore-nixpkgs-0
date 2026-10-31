From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 11:48:46 +0000
Message-ID: <580697.rc4431591571@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4431589458@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4431589458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4431591571
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,19 +7,24 @@
>    powershell,
>    darwin,
>    glibcLocales,
> +  git,

Maybe use gitMinimal instead of git?
