From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 09:58:36 +0000
Message-ID: <468537.rc2596202577@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596202577
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    '';
> +  };
> +
> +  libPath =
> +    lib.makeLibraryPath [
> +      cups
> +      libusb1
> +      libxml2_13

Does it also work with the (newer) `libxml2` ?  If not, it should probably be noted in the commit message.
