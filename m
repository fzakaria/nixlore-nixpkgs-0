From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:11:47 +0000
Message-ID: <564752.rc4175067861@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175067861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  protobuf,
> +  python3,
> +}:
> +
> +# Native (Rust) meshnet library consumed by nordvpn-linux's cgo bindings
> +# (github.com/NordSecurity/libtelio-go), which are already vendored as a Go
> +# dependency. Only the compiled `libtelio.so` is needed here -- the cgo
> +# header (telio.h) ships inside the libtelio-go module itself.

```suggestion
```
