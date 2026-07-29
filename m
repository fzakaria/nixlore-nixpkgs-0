From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaffer: init at 1.6.21.1
Date: Wed, 29 Jul 2026 19:58:53 +0000
Message-ID: <547180.rc3677666288@nixpkgs.nixlore.dev>
In-Reply-To: <547180.patch.131993664029@nixpkgs.nixlore.dev>
References: <547180@nixpkgs.nixlore.dev> <547180.patch.131993664029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547180#discussion_r3677666288
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaffer/package.nix b/pkgs/by-name/ga/gaffer/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +      With hooks in both C++ and Python, Gaffer's readily extensible API provides both professional studios and enthusiasts with the tools to add their own custom modules,
> +      nodes, and UI.
> +
> +      The workhorse of the production pipeline at Image Engine Design Inc., Gaffer has been used to build award-winning VFX for shows such as
> +      Jurassic World: Fallen Kingdom, Lost in Space, Logan, and Game of Thrones.
> +    '';
> +    homepage = "https://www.gafferhq.org/";

```suggestion
    homepage = "https://www.gafferhq.org/";
    changelog = "https://github.com/GafferHQ/gaffer/releases/tag/${finalAttrs.version}";
```
