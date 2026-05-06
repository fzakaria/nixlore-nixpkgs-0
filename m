From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:32:11 +0000
Message-ID: <507477.rc3198124929@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198124929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/windscribe.nix b/nixos/tests/windscribe.nix
> @@ -0,0 +1,21 @@
> +{
> +  name = "windscribe";
> +
> +  meta.maintainers = with (import ../../maintainers/maintainer-list.nix); [ syntheit ];

```suggestion
{ lib, ... }

{
  name = "windscribe";

  meta.maintainers = with lib.maintainers; [ syntheit ];
```
