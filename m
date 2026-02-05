From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive*: set pname and version
Date: Thu, 05 Feb 2026 22:00:01 +0000
Message-ID: <487432.rc2771337362@nixpkgs.nixlore.dev>
In-Reply-To: <487432.patch.8e0c1ac0c74d@nixpkgs.nixlore.dev>
References: <487432@nixpkgs.nixlore.dev> <487432.patch.8e0c1ac0c74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487432#discussion_r2771337362
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -47,6 +47,9 @@ lib.fix (
>        args:
>        (buildEnv (
>          {
> +          pname = name;
> +          inherit (lib.trivial) version;

If we can somehow read it i would try to use the texliveYear from https://github.com/NixOS/nixpkgs/blob/173bf6caf5e3b397dd404188773c24c460dad222/pkgs/tools/typesetting/tex/texlive/default.nix#L105
