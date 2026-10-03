From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:23:26 +0000
Message-ID: <564752.rc4175136765@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175136765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  buildInputs = [
> +    llvmPackages.libclang.lib
> +    libpcap
> +  ];
> +
> +  # root package of the workspace is `telio` (the cdylib we need); avoid
> +  # building the unrelated clis/* workspace members

```suggestion
  # avoid building the unrelated clis/* workspace members
```
