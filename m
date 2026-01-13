From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.3-10521
Date: Tue, 13 Jan 2026 23:29:47 +0000
Message-ID: <479735.rc2688443267@nixpkgs.nixlore.dev>
In-Reply-To: <479735.patch.f8dd1c275605@nixpkgs.nixlore.dev>
References: <479735@nixpkgs.nixlore.dev> <479735.patch.f8dd1c275605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479735#discussion_r2688443267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libuuid
> +    (python3.withPackages (ps: with ps; [ xattr ]))
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Reference implementation of the LTFS format Spec for stand alone tape drive.";

```suggestion
    description = "Reference implementation of the LTFS format Spec for stand alone tape drive";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
