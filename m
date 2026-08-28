From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Fri, 28 Aug 2026 19:16:25 +0000
Message-ID: <545384.rc3883375850@nixpkgs.nixlore.dev>
In-Reply-To: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3883375850
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -48,14 +48,57 @@ in
> [...]
> +          "/media/misc"
> +        ];
> +        description = ''
> +          Absolute paths to bind-mount as mutable to the service.
> +          These paths specified will be created and owned by the lidarr service {option}`user` and {option}`group`.
> +          These paths must still be selected manually at initial start-up for library usage.
> +
> +          If addtional paths are required for the service that are not owned by the lidarr user,

```suggestion
          If additional paths are required for the service that are not owned by the lidarr user,
```
