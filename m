From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove continuation escape at end of commands
Date: Wed, 18 Mar 2026 07:54:50 +0000
Message-ID: <497857.rc2951553562@nixpkgs.nixlore.dev>
In-Reply-To: <497857.patch.c4f5dfad0dfd@nixpkgs.nixlore.dev>
References: <497857@nixpkgs.nixlore.dev> <497857.patch.c4f5dfad0dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497857#discussion_r2951553562
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
> @@ -98,8 +98,8 @@ let
>        -toolprefix ${tools}/bin/ \
>        -use-external-Flocq \
>        -use-external-MenhirLib \
> -      ${target} \
> -    ''; # don't remove the \ above, the command gets appended in override below

This should not be removed. See comment.
