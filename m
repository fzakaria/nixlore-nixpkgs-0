From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nsswitch: fix subid handling, add gshadow database
Date: Tue, 08 Dec 2026 20:05:28 +0000
Message-ID: <566612.rc4846959585@nixpkgs.nixlore.dev>
In-Reply-To: <566612.patch.08de01069eec@nixpkgs.nixlore.dev>
References: <566612@nixpkgs.nixlore.dev> <566612.patch.08de01069eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566612#discussion_r4846959585
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -98,42 +104,31 @@
> [...]
> -          List of subuid entries to configure in {file}`/etc/nsswitch.conf`.
> -
> -          Note that "files" is always prepended.
> +          The subid entry to configure in {file}`/etc/nsswitch.conf`.
> +          This option is understood by the `new{u,g}idmap` programs.
>  
> -          This option only takes effect if nscd is enabled.
> +          Unlike the other nsswitch options, this only accepts a single entry.

not sure that prose is valuable.
```suggestion
```
