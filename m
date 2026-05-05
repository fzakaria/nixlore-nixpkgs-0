From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkpeak: init at 0-unstable-2026-01-12
Date: Tue, 05 May 2026 08:28:13 +0000
Message-ID: <513712.rc3187005110@nixpkgs.nixlore.dev>
In-Reply-To: <513712.patch.2c12dab2ac80@nixpkgs.nixlore.dev>
References: <513712@nixpkgs.nixlore.dev> <513712.patch.2c12dab2ac80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513712#discussion_r3187005110
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkpeak/package.nix b/pkgs/by-name/vk/vkpeak/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  makeWrapper,
> +  vulkan-headers,
> +  vulkan-loader,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vkpeak";
> +  version = "20260112";

```suggestion
  version = "0-unstable-2026-01-12";
```
According to <https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning>, I think that using this version schema makes sense because it resembles the versionless-style release
