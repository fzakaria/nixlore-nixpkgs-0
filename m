From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxx: 0-unstable-2025-08-18 -> 0.1.2
Date: Fri, 14 Nov 2025 14:32:58 +0000
Message-ID: <456564.rc2527725709@nixpkgs.nixlore.dev>
In-Reply-To: <456564.patch.23d2c8f52992@nixpkgs.nixlore.dev>
References: <456564@nixpkgs.nixlore.dev> <456564.patch.23d2c8f52992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456564#discussion_r2527725709
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
> @@ -2,26 +2,32 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-V0pBeh9u6iNt6hS1MpUau6nYBdfn9bELhR0GAMqTRmc=";
>    };
>  
> -  cargoHash = "sha256-1i+IAQc55HYrqJm3Hx0frphSQp7jYGa6i0eOvHVMdCI=";
> +  cargoHash = "sha256-WsV6IGKO3mwAXtqXHu+CP1dQ/tw1jsuZlfSZx4L2WIM=";
> +
> +  doCheck = false; # https://github.com/bgreenwell/doxx/issues/65

Please only skip that test with 
```
checkFlags = [
  "--skip=..."
]
```
