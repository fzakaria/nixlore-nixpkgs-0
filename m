From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Thu, 30 Apr 2026 02:12:54 +0000
Message-ID: <514568.rc3165269157@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.dfb031e0466a@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.dfb031e0466a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3165269157
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
> @@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://tangled.sh/@rockorager.dev/lsr";
>      description = "ls but with io_uring";
> -    changelog = "https://tangled.sh/@rockorager.dev/lsr/tags";
> +    changelog = "https://tangled.org/rockorager.dev/lsr/tags";

This one need to be extracted bc `homepage` changed
