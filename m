From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/netdata: Improve descriptions in netdata configuration options
Date: Tue, 22 Sep 2026 20:24:31 +0000
Message-ID: <565907.rc4076120362@nixpkgs.nixlore.dev>
In-Reply-To: <565907.patch.b35cd7370038@nixpkgs.nixlore.dev>
References: <565907@nixpkgs.nixlore.dev> <565907.patch.b35cd7370038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565907#discussion_r4076120362
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -194,13 +194,15 @@ in
> [...]
> +
>            Each top-level attribute denotes a path in the configuration
> -          directory as in environment.etc.
> -          Its value is the absolute path and must be readable by netdata.
> -          Cannot be combined with configText.
> +          directory as in `environment.etc`.
> +
> +          It's value is the absolute path and must be readable by netdata.

```suggestion
          Its value is the absolute path and must be readable by netdata.
```
