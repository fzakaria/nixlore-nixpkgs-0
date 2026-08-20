From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: enable strictDeps, enable structuredAttrs
Date: Thu, 20 Aug 2026 23:30:39 +0000
Message-ID: <552005.rc3826136057@nixpkgs.nixlore.dev>
In-Reply-To: <552005.rc3792835568@nixpkgs.nixlore.dev>
References: <552005@nixpkgs.nixlore.dev> <552005.rc3792835568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552005#discussion_r3826136057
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

Do you want me to switch it to `runtimeShellPackage` here, or is it okay as-is?
