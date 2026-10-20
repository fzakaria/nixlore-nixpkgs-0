From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 20 Oct 2026 17:47:19 +0000
Message-ID: <431137.rc4328277015@nixpkgs.nixlore.dev>
In-Reply-To: <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev> <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#discussion_r4328277015
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/core/package.nix b/pkgs/by-name/co/core/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitea,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "core";
> +  version = "0-unstable-2026-10-14";

They have not updated the version in while (6y), but still it seems they did version at some point, so  I think we may reflect that
https://codeberg.org/core-lang/core/src/branch/main/core/Cargo.toml

```suggestion
  version = "0.0.2-unstable-2026-10-14";
```
