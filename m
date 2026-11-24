From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 24 Nov 2026 16:40:14 +0000
Message-ID: <571580.rc4683316866@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4679823975@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4679823975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4683316866
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -15,6 +15,13 @@
>  
>  - `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
>  
> +- `git` on Darwin now reads {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, the same as on Linux and as Apple's {command}`/usr/bin/git` does. Before, it read only the {file}`gitconfig` in its own store path and ignored {file}`/etc`. The macOS keychain stays the default credential helper; to turn it off, reset the helper list in {file}`/etc/gitconfig` or {file}`~/.gitconfig`:

simplified readme
