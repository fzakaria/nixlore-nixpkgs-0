From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 13:22:16 +0000
Message-ID: <454801.rc2455121499@nixpkgs.nixlore.dev>
In-Reply-To: <454801.rc2454581623@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.rc2454581623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2455121499
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A KDE Plasma application to update your nixos system from a git repository";
> +    homepage = "https://github.com/pbek/nixbit";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ pbek ];
> +    platforms = platforms.linux;
> +    mainProgram = "nixbit";

Thank you.
