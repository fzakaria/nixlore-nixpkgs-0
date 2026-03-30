From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 18:40:21 +0000
Message-ID: <504873.rc3011547092@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3011511022@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3011511022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3011547092
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    util-linux # libmount
> +    acl
> +  ];
> +
> +  # The untrusted user that jai uses for strict sandboxes
> +  jaiUser = "jai";
> +
> +  configureFlags = [ "--with-untrusted-user=${finalAttrs.jaiUser}" ];

I think this is the last one for me; otherwise, this looks good to me.
