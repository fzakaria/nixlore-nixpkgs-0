From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: fix icon lookup
Date: Mon, 31 Aug 2026 23:53:15 +0000
Message-ID: <558386.rc3899503395@nixpkgs.nixlore.dev>
In-Reply-To: <558386.patch.5e89b200f9ee@nixpkgs.nixlore.dev>
References: <558386@nixpkgs.nixlore.dev> <558386.patch.5e89b200f9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558386#discussion_r3899503395
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -46,7 +46,7 @@ maven.buildMavenPackage (finalAttrs: {
>    };
>  
>    mvnParameters = "assembly:single";
> -  mvnHash = "sha256-k/bhq3TyiG+PvUogBeFGpgx+vBFdkEge6UnmnVPUjjg=";
> +  mvnHash = "sha256-UgRBwn2NJnKOl7KTOVx7u8i0gs4qV+1UzFpYg3Bv20A=";

```suggestion
  mvnHash = "sha256-k/bhq3TyiG+PvUogBeFGpgx+vBFdkEge6UnmnVPUjjg=";
```
