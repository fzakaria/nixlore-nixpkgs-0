From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Sun, 25 Oct 2026 10:33:25 +0000
Message-ID: <577887.rc4370521620@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4370020991@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4370020991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4370521620
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix
> @@ -0,0 +1,189 @@
> [...]
> +  `namePrefix`
> +  : Prefix for the name of the derivation that `source` defaults to. Use a
> +    prefix that identifies the option, because the store path name is the
> +    only clue in a build log.
> +
> +  `relativeTo`
> +  : Name of the directory that `target` is relative to, for the
> +    documentation of `target`. Use the syntax of an option description.

fair enough - i took it out
