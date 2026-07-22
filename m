From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Wed, 22 Jul 2026 14:53:40 +0000
Message-ID: <543252.rc3631280188@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3631280188
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    owner = "xtheeq";
> +    repo = "msnap";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Iy15f5dPO3WC/W1avDNYQdFERSXHxwH7ZrpUcIFeLhw=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bashInteractive ];

Nitpick:
```suggestion
  buildInputs = [ bashNonInteractive ];
```
I think you changed this because of a typo I made in my last comment (sorry), but this shouldn't *really* affect functionality.
