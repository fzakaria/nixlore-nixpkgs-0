From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: add bash to buildInputs
Date: Wed, 17 Jun 2026 07:32:17 +0000
Message-ID: <532372.rc3426365567@nixpkgs.nixlore.dev>
In-Reply-To: <532372.patch.bb6eada71568@nixpkgs.nixlore.dev>
References: <532372@nixpkgs.nixlore.dev> <532372.patch.bb6eada71568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532372#discussion_r3426365567
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth/package.nix b/pkgs/by-name/pl/plymouth/package.nix
> @@ -20,6 +20,7 @@
>    systemd,
>    xkeyboard-config,
>    fontconfig,
> +  bash,

```suggestion
  bashNonInteractive,
```
I think `bashNonInteractive` is more appropriate here because we're just using it for scripting
