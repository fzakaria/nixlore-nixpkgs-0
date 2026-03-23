From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Mon, 23 Mar 2026 07:49:34 +0000
Message-ID: <489532.rc2973397111@nixpkgs.nixlore.dev>
In-Reply-To: <489532.patch.93e8c9e165be@nixpkgs.nixlore.dev>
References: <489532@nixpkgs.nixlore.dev> <489532.patch.93e8c9e165be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532#discussion_r2973397111
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -38,47 +38,57 @@ in
> [...]
>  
>      dbPath = lib.mkOption {
> -      default = "/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite";
>        description = ''
> -        Absolute path to programs.sqlite.
> +        Absolute path to `programs.sqlite`, which contains mappings from binary names to package names.
> +
> +        If you use the channels release (nixexprs.tar.xz from https://releases.nixos.org),

```suggestion
        If you use the channels release (nixexprs.tar.xz from https://channels.nixos.org),
```
I just checked and releases.nixos.org doesn't seem to have nixexpr.tar.xz
