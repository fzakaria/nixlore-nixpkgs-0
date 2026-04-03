From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings.concatLines: call concatStringsSep directly
Date: Fri, 03 Apr 2026 16:54:11 +0000
Message-ID: <506077.rc3033574729@nixpkgs.nixlore.dev>
In-Reply-To: <506077.rc3032985800@nixpkgs.nixlore.dev>
References: <506077@nixpkgs.nixlore.dev> <506077.rc3032985800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506077#discussion_r3033574729
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -337,7 +337,7 @@ rec {
>  
>    /**
>      Concatenate a list of strings, adding a newline at the end of each one.
> -    Defined as `concatMapStrings (s: s + "\n")`.
> +    Defined as `str: concatStringsSep "\n" str + "\n"`.

Sure. Just did.
