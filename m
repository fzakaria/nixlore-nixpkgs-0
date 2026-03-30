From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extract xiso init
Date: Mon, 30 Mar 2026 16:03:00 +0000
Message-ID: <504292.rc3010750487@nixpkgs.nixlore.dev>
In-Reply-To: <504292.patch.47f8355c8a0b@nixpkgs.nixlore.dev>
References: <504292@nixpkgs.nixlore.dev> <504292.patch.47f8355c8a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504292#discussion_r3010750487
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-xiso/package.nix b/pkgs/by-name/ex/extract-xiso/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "extract-xiso";
> +    tag = "build-${finalAttrs.version}";
> +    hash = "sha256-KZxnS63MhpmzwxCPFi+op5l/vM6P9GYc+SXmNFmEyc8=";
> +  };
> +
> +  buildInputs = [ cmake ];
> +
> +  doCheck = true;

once again, it's true by default
```suggestion
```
