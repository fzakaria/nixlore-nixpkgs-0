From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 10 Dec 2025 12:54:25 +0000
Message-ID: <459211.rc2606557001@nixpkgs.nixlore.dev>
In-Reply-To: <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2606557001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -6,38 +6,47 @@
> [...]
> -  vendorHash = "sha256-5LRsT04T/CKv+YHaiM2g6giimWWXyzPju3iZuj2DfAY=";
> +  vendorHash = "sha256-cnusyughQitdvYhHtuvCGS9/LdI/ku7DETBdAWttKsY=";
>  
>    nativeBuildInputs = [
>      makeWrapper
>      installShellFiles
> +
> +    # Workaround for: "FATA[0000] mkdir /homeless-shelter: permission denied" when building completions

```suggestion
```
