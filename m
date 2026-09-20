From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sun, 20 Sep 2026 19:46:25 +0000
Message-ID: <539500.rc4057900690@nixpkgs.nixlore.dev>
In-Reply-To: <539500.patch.13305f9bdbda@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.patch.13305f9bdbda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r4057900690
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -263,6 +263,7 @@ let
>        # These keys are documented
>        description = str;
>        mainProgram = str;
> +      mainDarwinApp = str;

Can we document `meta.mainDarwinApp` in `doc/stdenv/meta.chapter.md`, including the required `.app` suffix?
