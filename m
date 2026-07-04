From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stamp: init at 0-unstable-2026-07-14
Date: Sat, 04 Jul 2026 12:18:22 +0000
Message-ID: <538354.rc3523184534@nixpkgs.nixlore.dev>
In-Reply-To: <538354.patch.101865f667dd@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev> <538354.patch.101865f667dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354#discussion_r3523184534
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  libportal-gtk4,
> +  libpsl,
> +  glib,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "stamp";
> +  version = "0-unstable-2026-07-03";

```suggestion
  pname = "stamp";
  version = "0-unstable-2026-07-03";
  __structuredAttrs = true;
  strictDeps = true;
```
