From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Thu, 27 Nov 2025 19:52:47 +0000
Message-ID: <465634.rc2569870305@nixpkgs.nixlore.dev>
In-Reply-To: <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2569870305
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gtk4
> +    libsecret
> +    libnma
> +    libnma-gtk4
> +  ];
> +
> +  configureFlags = [
> +    "--with-gtk4"

especially since you specify gtk4
