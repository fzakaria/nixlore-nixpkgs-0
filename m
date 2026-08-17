From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: enable strictDeps, enable structuredAttrs
Date: Mon, 17 Aug 2026 06:47:19 +0000
Message-ID: <552005.rc3794302548@nixpkgs.nixlore.dev>
In-Reply-To: <552005.rc3792835568@nixpkgs.nixlore.dev>
References: <552005@nixpkgs.nixlore.dev> <552005.rc3792835568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552005#discussion_r3794302548
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
> @@ -7,6 +7,7 @@
>    expat,
>    flex,
>    libevent,
> +  bashNonInteractive,

Seems like there are no docs for this. I only know about it as it's also used in [curl](https://github.com/NixOS/nixpkgs/blob/b7627803e9c5376c52a4b4fd16291770e08de9a7/pkgs/by-name/cu/curlMinimal/package.nix#L262)
