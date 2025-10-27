From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 16:28:14 +0000
Message-ID: <456025.rc2466316115@nixpkgs.nixlore.dev>
In-Reply-To: <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev> <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#discussion_r2466316115
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  smpeg,
> +  stdenv,
> +  libx11,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "onscripter-en";
> +  version = "2025-06-08";

if you insist on using that commit, consider following the `VERSION-unstable-DATE`[^1], where VERSION and DATE and (latest tag or 0) and the date of the commit you've used

[^1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

```suggestion
  version = "2025-06-08-unstable-2025-10-07";
```
(yes, looks overwhelming, but rules are rules)
