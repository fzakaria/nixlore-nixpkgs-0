From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 21:28:41 +0000
Message-ID: <552005.rc3792862495@nixpkgs.nixlore.dev>
In-Reply-To: <552005.rc3792835568@nixpkgs.nixlore.dev>
References: <552005@nixpkgs.nixlore.dev> <552005.rc3792835568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552005#discussion_r3792862495
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
> @@ -7,6 +7,7 @@
>    expat,
>    flex,
>    libevent,
> +  bashNonInteractive,

Oh, that one is new for me. I can change it if you want; it's defined in `all-packages.nix` as `runtimeShellPackage = bashNonInteractive;`, so it should not change anything apart from the name. 

Is there documentation somewhere on which is preferred? `bashNonInteractive` is more common in `nixpkgs` at the moment.
