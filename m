From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos{,/tests}/radicle: adopt; radicle-node: link radicle-ci-broker test
Date: Tue, 24 Mar 2026 10:48:37 +0000
Message-ID: <502983.rc2980652753@nixpkgs.nixlore.dev>
In-Reply-To: <502983.patch.64fb8b8c88c0@nixpkgs.nixlore.dev>
References: <502983@nixpkgs.nixlore.dev> <502983.patch.64fb8b8c88c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502983#discussion_r2980652753
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -440,5 +440,6 @@ in
>    meta.maintainers = with lib.maintainers; [
>      julm
>      lorenzleutgeb
> +    defelo
>    ];

```suggestion
  meta.maintainers = with lib.maintainers; [
    defelo
    julm
    lorenzleutgeb
  ];
```
