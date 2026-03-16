From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Mon, 16 Mar 2026 06:54:40 +0000
Message-ID: <470416.rc2938492075@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2938492075
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -689,6 +681,7 @@ in
>    gotenberg = runTest ./gotenberg.nix;
>    gotify-server = runTest ./gotify-server.nix;
>    gotosocial = runTest ./web-apps/gotosocial.nix;
> +  goupile = runTest ./web-apps/goupile/default.nix;

Will this work?

```suggestion
  goupile = runTest ./web-apps/goupile;
```
