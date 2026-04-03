From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.3.0
Date: Fri, 03 Apr 2026 19:08:42 +0000
Message-ID: <496867.rc3034034069@nixpkgs.nixlore.dev>
In-Reply-To: <496867.patch.84324ab6969a@nixpkgs.nixlore.dev>
References: <496867@nixpkgs.nixlore.dev> <496867.patch.84324ab6969a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496867#discussion_r3034034069
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-vision/package.nix b/pkgs/by-name/al/alice-vision/package.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $dev/share/aliceVision
> +    mv $out/share/aliceVision/cmake $dev/share/aliceVision
> +
> +    mkdir -p $dev/include/aliceVision
> +    mv $out/include/aliceVision/* $dev/include/aliceVision/
> +    mv $out/include/aliceVision_dependencies $dev/include

```suggestion
    mv $out/include/aliceVision_dependencies $dev/include/
```
