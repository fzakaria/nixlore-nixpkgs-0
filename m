From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 08 Aug 2026 19:36:47 +0000
Message-ID: <548099.rc3741440343@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3729706741@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3729706741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3741440343
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      toasteruwu
> +      lunar-seal
> +    ];
> +    license = [
> +      lib.licenses.agpl3Only
> +    ]
> +    ++ lib.optional isCef lib.licenses.bsd3;

Agreed, i second all of this.
