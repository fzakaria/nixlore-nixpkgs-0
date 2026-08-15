From: "xDAN7" <xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-profiles: init at 1.4.357.0
Date: Sat, 15 Aug 2026 16:28:11 +0000
Message-ID: <553001.rc3789761649@nixpkgs.nixlore.dev>
In-Reply-To: <553001.patch.c22eb12443c8@nixpkgs.nixlore.dev>
References: <553001@nixpkgs.nixlore.dev> <553001.patch.c22eb12443c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001#discussion_r3789761649
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-profiles/package.nix b/pkgs/by-name/vu/vulkan-profiles/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    ))
> +  ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-utility-libraries
> +    valijson
> +    jsoncpp

currently working on changing that
```suggestion
    (jsoncpp.override { enableStatic = true; })
```
