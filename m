From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sun, 04 Jan 2026 07:58:39 +0000
Message-ID: <454213.rc2659484499@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2659187866@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2659187866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2659484499
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Privacy-first PDF toolkit";
> +    mainProgram = "bentopdf";
> +    homepage = "https://bentopdf.com";
> +    changelog = "https://github.com/alam00000/bentopdf/releases";
> +    license = lib.licenses.asl20;

Ah, thanks, I forgot to mirror the license change in one of the recent versions.
