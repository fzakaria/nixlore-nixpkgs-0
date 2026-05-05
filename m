From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkpeak: init at 0-unstable-2026-01-12
Date: Tue, 05 May 2026 08:21:03 +0000
Message-ID: <513712.rc3186965965@nixpkgs.nixlore.dev>
In-Reply-To: <513712.patch.2c12dab2ac80@nixpkgs.nixlore.dev>
References: <513712@nixpkgs.nixlore.dev> <513712.patch.2c12dab2ac80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513712#discussion_r3186965965
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkpeak/package.nix b/pkgs/by-name/vk/vkpeak/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Synthetic benchmark for measuring peak capabilities of Vulkan devices";
> +    homepage = "https://github.com/nihui/vkpeak";
> +    license = lib.licenses.mit;
> +    mainProgram = "vkpeak";
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers [ moeleak ];
```
