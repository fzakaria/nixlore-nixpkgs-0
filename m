From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] waifu2x-ncnn-vulkan: init at 20250915
Date: Sun, 04 Jan 2026 17:33:11 +0000
Message-ID: <464214.rc2659815740@nixpkgs.nixlore.dev>
In-Reply-To: <464214.r3625102554@nixpkgs.nixlore.dev>
References: <464214@nixpkgs.nixlore.dev> <464214.r3625102554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464214#discussion_r2659815740
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "waifu2x-ncnn-vulkan";
> +  version = "20250915";
> +
> +  src = fetchFromGitHub {
> +    owner = "nihui";
> +    repo = "waifu2x-ncnn-vulkan";
> +    rev = "a86cfb043e6482b5f08778a114df9b5faf6e73b7";

- https://github.com/nihui/waifu2x-ncnn-vulkan/releases/tag/20250915
```suggestion
    tag = "20250915";
```
