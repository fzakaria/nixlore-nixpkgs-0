From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Mon, 10 Nov 2025 14:31:00 +0000
Message-ID: <459070.rc2510793056@nixpkgs.nixlore.dev>
In-Reply-To: <459070.rc2508672316@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.rc2508672316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r2510793056
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    license = lib.licenses.free;
> +    longDescription = ''
> +      Defold is a completely free to use game engine for development of desktop, mobile, console and web games.
> +    '';
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode
> +      binaryNativeCode
> +    ];

I'll see if I can make it work :)

Edit: From some initial testing, this seems fairly difficult and I'd prefer not doing so for now
