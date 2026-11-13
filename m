From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] movim: patch for authorization bypass
Date: Fri, 13 Nov 2026 12:34:23 +0000
Message-ID: <587577.rc4563296211@nixpkgs.nixlore.dev>
In-Reply-To: <587577.patch.497b540e3c00@nixpkgs.nixlore.dev>
References: <587577@nixpkgs.nixlore.dev> <587577.patch.497b540e3c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587577#discussion_r4563296211
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
> @@ -71,6 +72,13 @@ php.buildComposerProject2 (finalAttrs: {
>      hash = "sha256-YDXEdhtubI0ZGUwiRoCe+Wh4ieHOMmUODs3waE7xb0U=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

I think it would be great to have a comment explaining what the patch does and whether it should be removed at the next bump.
