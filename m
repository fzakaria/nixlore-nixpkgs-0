From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:18:33 +0000
Message-ID: <564752.rc4175100180@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175100180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  # (see llt-proto-rev.patch below); this repoints the vendored dependency
> +  # at an unmerged upstream fix instead of the tagged release.
> +  cargoPatches = [
> +    ./llt-proto-rev.patch
> +  ];
> +
> +  # upstream's test_runner.sh re-execs itself under sudo when available,
> +  # which isn't meaningful (or available) in the build sandbox.

```suggestion
  # do not re-exec with sudo
```
