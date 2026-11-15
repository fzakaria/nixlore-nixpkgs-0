From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sun, 15 Nov 2026 12:05:37 +0000
Message-ID: <586292.rc4578285815@nixpkgs.nixlore.dev>
In-Reply-To: <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev> <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#discussion_r4578285815
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -643,6 +683,32 @@ let
> [...]
> +
> +    : 2\. Function argument
> +
> +    `file`
> +
> +    : 3\. Function argument
> +  */
> +  unifyModuleSyntax' =

This adds to the public interface, can we at least state that its internal use only?
We should do this to more module system helpers imho, to reduce the coupling surface in remote repos.
