From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdotool: init at 0.5.3
Date: Thu, 03 Sep 2026 18:46:33 +0000
Message-ID: <559597.rc3927634568@nixpkgs.nixlore.dev>
In-Reply-To: <559597.patch.3f7b95432231@nixpkgs.nixlore.dev>
References: <559597@nixpkgs.nixlore.dev> <559597.patch.3f7b95432231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559597#discussion_r3927634568
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wd/wdotool/package.nix b/pkgs/by-name/wd/wdotool/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "Wayland-native input and window automation tool";
> +    homepage = "https://github.com/cushycush/wdotool";
> +    changelog = "https://github.com/cushycush/wdotool/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses;
      OR [
        asl20
        mit
      ];
```
By default a list of licenses is treated as "all these licenses together", but this package can be licensed under either of these licenses, at the users discretion.
