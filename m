From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.1 -> 3.4.3
Date: Wed, 27 May 2026 16:37:44 +0000
Message-ID: <522245.rc3312332123@nixpkgs.nixlore.dev>
In-Reply-To: <522245.rc3279117404@nixpkgs.nixlore.dev>
References: <522245@nixpkgs.nixlore.dev> <522245.rc3279117404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522245#discussion_r3312332123
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -23,27 +23,22 @@
> [...]
> +  preBuild = ''
> +    patchShebangs ./runtests.py
> +  '';
> 
>    nativeBuildInputs = [
>      updateAutotoolsGnuConfigScriptsHook
>      perl
> +    python3

Apologies, been taking a break because of pretty bad burnout. Resolved.
