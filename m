From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Mon, 06 Oct 2025 11:35:14 +0000
Message-ID: <447147.rc2405861322@nixpkgs.nixlore.dev>
In-Reply-To: <447147.patch.21bd89d4052d@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev> <447147.patch.21bd89d4052d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#discussion_r2405861322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librespot-ma/package.nix b/pkgs/by-name/li/librespot-ma/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-vPiI8llXB6+ahX+iad/Ut81D3iZcTSVmYGDXXwApk/w=";
> +  };
> +
> +  cargoHash = "sha256-Lujz2revTAok9B0hzdl8NVQ5XMRY9ACJzoQHIkIgKMg=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper

```suggestion
```
that looks unused
