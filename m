From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Sat, 03 Oct 2026 16:40:50 +0000
Message-ID: <565342.rc4173959913@nixpkgs.nixlore.dev>
In-Reply-To: <565342.patch.bc60db8c25d4@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev> <565342.patch.bc60db8c25d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342#discussion_r4173959913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
> @@ -18,59 +17,19 @@
> [...]
> -  version = "260728-bbde8f452";
> +  version = "260919-28c46a116";
>    pname = "photoprism";
>  
>    src = fetchFromGitHub {
>      owner = "photoprism";
>      repo = "photoprism";
>      rev = version;

```suggestion
    tag = version;
```
