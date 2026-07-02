From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge: 1.26.0-unstable-2024-08-27 -> unstable-2026-06-05-5000072
Date: Thu, 02 Jul 2026 10:28:41 +0000
Message-ID: <529989.rc3512318487@nixpkgs.nixlore.dev>
In-Reply-To: <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
References: <529989@nixpkgs.nixlore.dev> <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529989#discussion_r3512318487
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matterbridge/package.nix b/pkgs/by-name/ma/matterbridge/package.nix
> @@ -2,28 +2,31 @@
> [...]
> +  nomsteams ? true, # msteams uses a lot of RAM (3GB) while building, without msteams 0,5GB
> +  nozulip ? false
>  }:
>  
>  buildGoModule {
>    pname = "matterbridge";
> -  version = "1.26.0-unstable-2024-08-27";
> +  version = "unstable-2026-06-05-5000072";

```suggestion
  version = "1.26.0-unstable-2026-06-05";
```
Per convention, the git commit is not mentioned. And the version starts with the last stable release.
