From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Mon, 29 Dec 2025 08:26:41 +0000
Message-ID: <474935.c3695832932@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#issuecomment-3695832932
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/45fb05b2-6cf3-491c-80e5-46b41cf2fbc1

I've installed your wrapper locally. The left is btop with the wrapper and the right is without. Both are normal variant, not `-rocm` one. I don't see any difference, and also haven't found any settings controlling extra functionalities.

https://github.com/user-attachments/assets/75315289-c7f6-4b10-b730-01d73dae8a86

This is the `rocm` variant that I use daily, without security wrapper.

> @Aleksanaa do you have pkg.rocm-smi installed

I don't, but we have it linked in `rocm` variant: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bt/btop/package.nix#L52
