From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulse-visualizer: init at 1.2.2
Date: Tue, 12 Aug 2025 01:45:54 +0000
Message-ID: <432723.rc2268378228@nixpkgs.nixlore.dev>
In-Reply-To: <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev> <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723#discussion_r2268378228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = {
> +    description = "Real-time audio visualizer inspired by MiniMeters";
> +    homepage = "https://github.com/Beacroxx/pulse-visualizer";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ miyu ];
> +    platforms = lib.platforms.linux;
> +    badPlatforms = [ "aarch64-linux" ];

```suggestion
    platforms = lib.platforms.x86_64;
    badPlatforms = lib.platforms.darwin;
```

Sorry, actually I think this might be a better choice since pipewire does work on other POSIX systems such as FreeBSD.
