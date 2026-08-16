From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 21:15:12 +0000
Message-ID: <552005.rc3792835568@nixpkgs.nixlore.dev>
In-Reply-To: <552005.patch.7e5fe0284a1f@nixpkgs.nixlore.dev>
References: <552005@nixpkgs.nixlore.dev> <552005.patch.7e5fe0284a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552005#discussion_r3792835568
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

Shouldn't this be `runtimeShellPackage`?
