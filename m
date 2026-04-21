From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Tue, 21 Apr 2026 01:10:23 +0000
Message-ID: <495506.rc3114479839@nixpkgs.nixlore.dev>
In-Reply-To: <495506@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3114479839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/linux.nix b/pkgs/by-name/tu/tuple/linux.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontPatchELF = true;

```suggestion
  dontUnpack = true;
```
We can just omit those and now linux and darwin are so similar that two files do not make sense.
