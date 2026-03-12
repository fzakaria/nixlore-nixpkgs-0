From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] surfshark: init
Date: Thu, 12 Mar 2026 00:29:24 +0000
Message-ID: <498676.rc2921642796@nixpkgs.nixlore.dev>
In-Reply-To: <498676.patch.f6d3bf38dd7a@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev> <498676.patch.f6d3bf38dd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676#discussion_r2921642796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/surfshark.nix b/nixos/modules/services/networking/surfshark.nix
> @@ -0,0 +1,44 @@
> [...]
> +        procps
> +        which
> +        iputils
> +      ];
> +    };
> +
> +    # surfsharkd — per-user daemon (IPC bridge between GUI and system daemon)
> +    systemd.user.services.surfsharkd = {

```suggestion
    systemd.user.services.surfsharkd = {
      serviceConfig.Description = "surfsharkd — per-user daemon (IPC bridge between GUI and system daemon)";
```
