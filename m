From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sonarr: conditionally provision required directories with StateDirectory
Date: Sun, 25 Jan 2026 16:54:02 +0000
Message-ID: <479148.rc2725723396@nixpkgs.nixlore.dev>
In-Reply-To: <479148.patch.1636693d94e0@nixpkgs.nixlore.dev>
References: <479148@nixpkgs.nixlore.dev> <479148.patch.1636693d94e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479148#discussion_r2725723396
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
> @@ -35,24 +40,36 @@ in
> [...]
>        };
> 
>        group = lib.mkOption {
>          type = lib.types.str;
>          default = "sonarr";
> -        description = "Group under which Sonaar runs.";
> +        description = ''
> +          Group account under which prosody runs.

```suggestion
          Group account under which sonarr runs.
```
