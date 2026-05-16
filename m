From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Sat, 16 May 2026 21:21:06 +0000
Message-ID: <520142.rc3253525319@nixpkgs.nixlore.dev>
In-Reply-To: <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3253525319
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
> @@ -0,0 +1 @@
> +{ python3 }: (python3.pkgs.callPackage ./default.nix { })

99.95% sure you dont need this, you can just delete this and rename your current default.nix to package.nix, nixpkgs will handle it
