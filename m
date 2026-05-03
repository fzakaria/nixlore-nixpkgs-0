From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: unpin nodejs
Date: Sun, 03 May 2026 23:42:19 +0000
Message-ID: <516267.rc3178949061@nixpkgs.nixlore.dev>
In-Reply-To: <516267.rc3178946906@nixpkgs.nixlore.dev>
References: <516267@nixpkgs.nixlore.dev> <516267.rc3178946906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516267#discussion_r3178949061
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -2,7 +2,7 @@
>    pkgs,
>    lib,
>    makeWrapper,
> -  nodejs ? pkgs.nodejs_20,

Yes i aknowleged that in pr description
> which it used previously anyway
