From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove different-error
Date: Tue, 15 Sep 2026 14:03:24 +0000
Message-ID: <562598.rc4016457131@nixpkgs.nixlore.dev>
In-Reply-To: <562598.rc4014823395@nixpkgs.nixlore.dev>
References: <562598@nixpkgs.nixlore.dev> <562598.rc4014823395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562598#discussion_r4016457131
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

Makes sense. Let's keep this PR to removing different-error. I can follow up later (explicit novalkun on the test, or inherit from the package).
