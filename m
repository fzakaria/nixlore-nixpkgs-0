From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convoyeur: init at 0.1.1
Date: Thu, 12 Mar 2026 09:46:18 +0000
Message-ID: <499017.rc2923436792@nixpkgs.nixlore.dev>
In-Reply-To: <499017.patch.fe9ae53f0dbf@nixpkgs.nixlore.dev>
References: <499017@nixpkgs.nixlore.dev> <499017.patch.fe9ae53f0dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499017#discussion_r2923436792
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convoyeur/package.nix b/pkgs/by-name/co/convoyeur/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "IRCv3 FILEHOST extension adapter to external file upload services";
> +    homepage = "https://codeberg.org/classabbyamp/convoyeur";
> +    mainProgram = "convoyeur";
> +    license = lib.licenses.liliq-p-11;
> +    platforms = lib.platforms.linux;

What about this is specific to Linux?  Generally platforms should be broad when there's doubt.
