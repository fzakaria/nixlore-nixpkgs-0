From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0 -> 0.5.0-unstable-2025-07-01
Date: Wed, 16 Jul 2025 09:03:19 +0000
Message-ID: <425724.rc2209738407@nixpkgs.nixlore.dev>
In-Reply-To: <425724.patch.feb978d50807@nixpkgs.nixlore.dev>
References: <425724@nixpkgs.nixlore.dev> <425724.patch.feb978d50807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425724#discussion_r2209738407
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -6,22 +6,22 @@
> [...]
> +    rev = "f04c1d0dcd6d800e079f33b8431b17fa00afeeb1";
> +    hash = "sha256-ZJeXGT5oajynk44550W4qz+OZEx7y52Wwy+DYzrHZig=";
>    };
>  
> -  cargoHash = "sha256-s2em9v4SRQdC0aCD4ZXyhNNYnVKkg9XFzxkOlEFHmL0=";
> -  passthru.updateScript = nix-update-script { };
> +  cargoHash = "sha256-bsoxWjOMzRRtFGEaaqK0/adhGpDcejCIY0Pzw1HjQ5U=";
> +  passthru.updateScript = unstableGitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
