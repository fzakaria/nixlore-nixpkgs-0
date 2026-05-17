From: "Thomas97460" <Thomas97460@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Sun, 17 May 2026 11:27:41 +0000
Message-ID: <520142.rc3254540140@nixpkgs.nixlore.dev>
In-Reply-To: <520142.rc3253525319@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.rc3253525319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3254540140
X-GitHub-Login: Thomas97460
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
> @@ -0,0 +1 @@
> +{ python3 }: (python3.pkgs.callPackage ./default.nix { })

I tried that, but it does not evaluate: `buildPythonApplication` and the Python dependencies are not available directly from the by-name top-level callPackage scope. That is why I used the small `python3.pkgs.callPackage` wrapper.
