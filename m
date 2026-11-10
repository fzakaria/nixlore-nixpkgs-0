From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 21:34:19 +0000
Message-ID: <481455.rc4530813650@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4491677185@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4491677185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4530813650
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    patchelf $gui/bin/cfait-gui --add-rpath "${
> +      lib.makeLibraryPath [
> +        wayland
> +        libx11
> +        libxcursor
> +        libxi
> +        libxkbcommon
> +      ]

Oh indeed this makes it much less sluggier. Could you share where you found the documentation about this? `iced` documentation doesn't return anything about `vulkan` or `wgpu` :/
