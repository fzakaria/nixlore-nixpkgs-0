From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 18:48:10 +0000
Message-ID: <530494.rc3423210850@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.6e1ee9d8e21e@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.6e1ee9d8e21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3423210850
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fip-c/package.nix b/pkgs/by-name/fi/fip-c/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  dontUnpack = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion
```
For FOSS projects, we typically try to build from source unless there's a really good reason not to.
