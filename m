From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: add license to wrapper
Date: Fri, 25 Sep 2026 12:25:03 +0000
Message-ID: <562117.rc4104447646@nixpkgs.nixlore.dev>
In-Reply-To: <562117.patch.e535c3e9cef4@nixpkgs.nixlore.dev>
References: <562117@nixpkgs.nixlore.dev> <562117.patch.e535c3e9cef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562117#discussion_r4104447646
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
> @@ -53,6 +53,7 @@ let
>        {
>          nativeBuildInputs = [ makeWrapper ];
>          inherit (coq-jupyter) pname version;
> +        meta.license = coq-jupyter.meta.license;

This is technically MIT as this launcher package doesn't actually contain coq. But I am not sure if that is intuitive to a user :/
