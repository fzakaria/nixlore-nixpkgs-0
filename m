From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:18:56 +0000
Message-ID: <564752.rc4175102498@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175102498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  # upstream's own CI build sets this too (ci/build_libtelio.sh) -- skips a
> +  # git-secrets pre-commit-hook check that's irrelevant to building from a
> +  # release tarball
> +  env.BYPASS_LLT_SECRETS = "1";
> +
> +  # llt-proto's published crate is missing a .proto file its build.rs needs
> +  # (see llt-proto-rev.patch below); this repoints the vendored dependency
> +  # at an unmerged upstream fix instead of the tagged release.

```suggestion
  # llt-proto's published crate is missing a .proto file its build.rs needs
```
