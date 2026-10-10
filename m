From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minuspod: init at 2.98.2
Date: Sat, 10 Oct 2026 22:12:57 +0000
Message-ID: <568344.rc4239388301@nixpkgs.nixlore.dev>
In-Reply-To: <568344.patch.5e28b7574fcc@nixpkgs.nixlore.dev>
References: <568344@nixpkgs.nixlore.dev> <568344.patch.5e28b7574fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568344#discussion_r4239388301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minuspod.nix b/nixos/tests/minuspod.nix
> @@ -0,0 +1,24 @@
> +{ lib, ... }:
> +{
> +  name = "minuspod";
> +  meta.maintainers = with lib.maintainers; [ tlvince ];
> +
> +  nodes.machine =

```suggestion
  containers.machine =
```
