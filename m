From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-rs: init at 0.4.3
Date: Wed, 11 Nov 2026 14:08:22 +0000
Message-ID: <586232.rc4538882059@nixpkgs.nixlore.dev>
In-Reply-To: <586232.patch.31c76a6a8bbc@nixpkgs.nixlore.dev>
References: <586232@nixpkgs.nixlore.dev> <586232.patch.31c76a6a8bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586232#discussion_r4538882059
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-rs/default.nix b/pkgs/development/python-modules/hatch-rs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "hatch-rs";
> +  version = "0.4.3";
> +  pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```

That's the default now :)
