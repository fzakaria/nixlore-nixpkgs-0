From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.27.2 -> 0.31.0
Date: Sat, 27 Jun 2026 07:51:54 +0000
Message-ID: <535791.rc3485614094@nixpkgs.nixlore.dev>
In-Reply-To: <535791.patch.4958cbdb484d@nixpkgs.nixlore.dev>
References: <535791@nixpkgs.nixlore.dev> <535791.patch.4958cbdb484d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535791#discussion_r3485614094
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -16,32 +17,44 @@ let
> [...]
> +            actual_image.width = stored_image.width;
> +            actual_image.height = stored_image.height;
> +        }
> +        if let (Some(actual_audio), Some(stored_audio)) = (&mut actual.audio, &stored.audio) {'
>    '';
>  
>    preCheck = ''
> +    export HOME=$TMPDIR

Please use `tmpdirAsHomeHook`.
