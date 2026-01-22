From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fde_boot_pw: init at 0.1
Date: Thu, 22 Jan 2026 13:34:07 +0000
Message-ID: <481342.rc2716943586@nixpkgs.nixlore.dev>
In-Reply-To: <481342.rc2715622064@nixpkgs.nixlore.dev>
References: <481342@nixpkgs.nixlore.dev> <481342.rc2715622064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481342#discussion_r2716943586
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fde_boot_pw/package.nix b/pkgs/by-name/pa/pam_fde_boot_pw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  mesonFlags = [
> +    (lib.mesonOption "pam-mod-dir" "${placeholder "out"}/lib/security")
> +  ];
> +
> +  meta = {
> +    description = "PAM module for leveraging disk encryption password in the PAM session";
> +    longDescription = ''

Thanks. Looks good.
