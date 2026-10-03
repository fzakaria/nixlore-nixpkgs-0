From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:19:33 +0000
Message-ID: <564752.rc4175106708@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175106708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  # aws-lc-sys (pulled in transitively via rustls) shells out to cmake, and
> +  # its bindgen build step needs libclang (bindgenHook sets LIBCLANG_PATH).
> +  # neptun's build.rs shells out to `git log` for a version string (falls
> +  # back to an empty string harmlessly when not run inside a git checkout)
> +  # and its tests link against libpcap.
> +  # llt-proto (and possibly others) compile .proto files via prost-build,
> +  # which shells out to `protoc`.

```suggestion
```
