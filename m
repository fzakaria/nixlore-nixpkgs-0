From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: patch script interpreters before userspace builds
Date: Mon, 26 Oct 2026 21:21:22 +0000
Message-ID: <578710.rc4382631970@nixpkgs.nixlore.dev>
In-Reply-To: <578710.patch.464c449ffd37@nixpkgs.nixlore.dev>
References: <578710@nixpkgs.nixlore.dev> <578710.patch.464c449ffd37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578710#discussion_r4382631970
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -181,6 +184,7 @@ let
>            libtirpc
>            pam
>          ]
> +        ++ optional buildUser bashNonInteractive
>          ++ optional buildUser openssl
>          ++ optional buildUser curl

```suggestion
bashNonInteractive
openssl
curl
]
```
