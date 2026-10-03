From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:29:12 +0000
Message-ID: <564752.rc4175170064@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175170064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  # telio_utils::git::version_tag() reads its version from a 129-byte
> +  # placeholder baked into the binary at a fixed offset, replaced in place
> +  # post-build (see ci/insert_libtelio_version.py upstream). Without this,
> +  # it just logs "VERSION_PLACEHOLDER@@@..." verbatim -- cosmetic only, but
> +  # replicate it anyway for sane log output.

```suggestion
  # telio_utils::git::version_tag() reads the version from a fixed offset
```
