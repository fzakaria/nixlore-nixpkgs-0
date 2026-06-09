From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 09 Jun 2026 13:45:09 +0000
Message-ID: <529731.rc3381099454@nixpkgs.nixlore.dev>
In-Reply-To: <529731.patch.6baa82facdcc@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.patch.6baa82facdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3381099454
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofer-gui/package.nix b/pkgs/by-name/sp/spoofer-gui/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ...
> +}@args:
> +
> +spoofer.override (
> +  {
> +    withGUI = true;
> +  }
> +  // removeAttrs args [ "spoofer" ]

This work? Wow. Looks so cursed.
