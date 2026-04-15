From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Wed, 15 Apr 2026 00:39:17 +0000
Message-ID: <510065.rc3083297550@nixpkgs.nixlore.dev>
In-Reply-To: <510065.rc3082712193@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev> <510065.rc3082712193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#discussion_r3083297550
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -239,6 +239,10 @@ rec {
>      config = "m68k-unknown-linux-gnu";
>    };
>  
> +  sh4 = {
> +    config = "sh4-unknown-linux-gnu";

Ok, compiling this right now to see.
