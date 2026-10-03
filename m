From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:29:41 +0000
Message-ID: <564752.rc4175172384@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175172384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libdrop/default.nix b/pkgs/by-name/no/nordvpn/libdrop/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fetchFromGitHub,
> +  sqlite,
> +}:
> +
> +# Native (Rust) fileshare library consumed by nordvpn-linux's cgo bindings
> +# (github.com/NordSecurity/libdrop-go), which are already vendored as a Go
> +# dependency. Only the compiled `libnorddrop.so` is needed here -- the cgo
> +# header ships inside the libdrop-go module itself.

```suggestion
```
