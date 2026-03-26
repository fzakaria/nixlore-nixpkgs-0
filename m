From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Thu, 26 Mar 2026 00:52:32 +0000
Message-ID: <503456.rc2991871640@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r2991871640
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    vulkan-headers
> +    vulkan-loader
> +  ];
> +
> +  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DISTORM" "${distorm}")

```suggestion
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DISTORM" "${python313Packages.distorm3.src}")
```
