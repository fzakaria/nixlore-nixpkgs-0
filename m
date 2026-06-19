From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttnn-visualizer: init 0.88.0
Date: Fri, 19 Jun 2026 19:47:53 +0000
Message-ID: <529591.rc3444328867@nixpkgs.nixlore.dev>
In-Reply-To: <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
References: <529591@nixpkgs.nixlore.dev> <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529591#discussion_r3444328867
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +        pname = "flask-cors";
> +        version = "6.0.2";
> +        pyproject = true;
> +
> +        src = fetchPypi {
> +          pname = "flask_cors";
> +          inherit version;
> +          sha256 = "6e118f3698249ae33e429760db98ce032a8bf9913638d085ca0f4c5534ad2423";

```suggestion
          hash = "6e118f3698249ae33e429760db98ce032a8bf9913638d085ca0f4c5534ad2423";
```

The hash itself looks weird.
