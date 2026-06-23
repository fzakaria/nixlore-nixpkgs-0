From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snip: 0.15.0 -> 0.20.0
Date: Tue, 23 Jun 2026 10:59:45 +0000
Message-ID: <534383.rc3459154125@nixpkgs.nixlore.dev>
In-Reply-To: <534383.patch.31dd67110e77@nixpkgs.nixlore.dev>
References: <534383@nixpkgs.nixlore.dev> <534383.patch.31dd67110e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534383#discussion_r3459154125
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snip/package.nix b/pkgs/by-name/sn/snip/package.nix
> @@ -2,21 +2,24 @@
>    lib,
>    fetchFromGitHub,
>    buildGoModule,
> +  git,

```suggestion
  gitMinimal,
```
