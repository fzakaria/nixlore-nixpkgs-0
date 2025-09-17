From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] applesauce: init at 0.5.19
Date: Wed, 17 Sep 2025 04:31:39 +0000
Message-ID: <441001.rc2354270677@nixpkgs.nixlore.dev>
In-Reply-To: <441001.rc2328804738@nixpkgs.nixlore.dev>
References: <441001@nixpkgs.nixlore.dev> <441001.rc2328804738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441001#discussion_r2354270677
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      maxicode
> +    ];
> +    mainProgram = "applesauce";
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];

i see now. and yes, it's still acceptable
```suggestion
    platforms = lib.platforms.darwin;
```
`lib.platforms.darwin` is just these two, but a bit more compact
