From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrserver: init at 141
Date: Sun, 01 Mar 2026 01:08:48 +0000
Message-ID: <472989.rc2868103218@nixpkgs.nixlore.dev>
In-Reply-To: <472989.patch.b1bb741aead4@nixpkgs.nixlore.dev>
References: <472989@nixpkgs.nixlore.dev> <472989.patch.b1bb741aead4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472989#discussion_r2868103218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torrserver/package.nix b/pkgs/by-name/to/torrserver/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # For version > 137, go 1.26 required
> +  version = "137";
> +
> +  src = fetchFromGitHub {
> +    owner = "YouROK";
> +    repo = "TorrServer";
> +    rev = "MatriX.${version}";

```suggestion
    tag = "MatriX.${version}";
```
