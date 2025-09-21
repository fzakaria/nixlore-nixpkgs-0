From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Sun, 21 Sep 2025 09:46:47 +0000
Message-ID: <439591.rc2366151884@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2366151884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  nativeBuildInputs = [
> +    wails
> +    pkg-config
> +    autoPatchelfHook
> +    nodejs
> +    npmHooks.npmConfigHook
> +    copyDesktopItems
> +    # Ensure pkg-config in strict deps setups finds webkit2gtk-4.1.pc

For me, deleting these software can also build successfully
