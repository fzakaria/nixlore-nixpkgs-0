From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] waifu2x-ncnn-vulkan: init at 20250915
Date: Sun, 04 Jan 2026 17:31:46 +0000
Message-ID: <464214.rc2659814833@nixpkgs.nixlore.dev>
In-Reply-To: <464214.r3625102554@nixpkgs.nixlore.dev>
References: <464214@nixpkgs.nixlore.dev> <464214.r3625102554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464214#discussion_r2659814833
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ncnn implementation of waifu2x converter";
> +    homepage = "https://github.com/nihui/waifu2x-ncnn-vulkan";
> +    maintainers = with lib.maintainers; [ Dry-Leaf ];
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "ncnn implementation of waifu2x converter";
    homepage = "https://github.com/nihui/waifu2x-ncnn-vulkan";
    maintainers = with lib.maintainers; [ Dry-Leaf ];
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
```
