From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove different-error
Date: Tue, 15 Sep 2026 10:59:59 +0000
Message-ID: <562598.rc4014823395@nixpkgs.nixlore.dev>
In-Reply-To: <562598.patch.e5aad852a122@nixpkgs.nixlore.dev>
References: <562598@nixpkgs.nixlore.dev> <562598.patch.e5aad852a122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562598#discussion_r4014823395
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -1,7 +1,7 @@
>  { lib, ... }:
>  {
>    name = "nordvpn";
> -  meta.maintainers = with lib.maintainers; [ different-error ];

```suggestion
  meta.maintainers = with lib.maintainers; [ novalkun ];
```

just in case i think my name is also needed here, just like previous maintainer
