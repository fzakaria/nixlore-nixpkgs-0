From: "last-genius" <last-genius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyrna: init at v2.26.0
Date: Thu, 19 Feb 2026 08:21:31 +0000
Message-ID: <491786.rc2826291185@nixpkgs.nixlore.dev>
In-Reply-To: <491786.rc2823289677@nixpkgs.nixlore.dev>
References: <491786@nixpkgs.nixlore.dev> <491786.rc2823289677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491786#discussion_r2826291185
X-GitHub-Login: last-genius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyrna/package.nix b/pkgs/by-name/ny/nyrna/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "Suspend games and applications.";
> +    longDescription = ''
> +      Similar to the suspend mode on consoles, easily suspend and resume your PC games with the push of a button.
> +    '';
> +    homepage = "https://nyrna.merritt.codes/";
> +    license = lib.licenses.gpl3;

changed to plus, that was not obvious aside from https://github.com/Merrit/nyrna/blob/ee96407f298f57bd9f10737f28bd512aa6feed4e/packaging/linux/codes.merritt.Nyrna.metainfo.xml#L20
