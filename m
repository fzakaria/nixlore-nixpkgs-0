From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:13:12 +0000
Message-ID: <476061.rc2656979482@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656979482
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -413,6 +419,7 @@ mapAliases {
>    check_smartmon = throw "'check_smartmon' has been renamed to/replaced by 'nagiosPlugins.check_smartmon'"; # Converted to throw 2025-10-27
>    check_systemd = throw "'check_systemd' has been renamed to/replaced by 'nagiosPlugins.check_systemd'"; # Converted to throw 2025-10-27
>    check_zfs = throw "'check_zfs' has been renamed to/replaced by 'nagiosPlugins.check_zfs'"; # Converted to throw 2025-10-27
> +  checkpwn = throw "'checkpwn' has been removed, as it has been unmaintained since september 2023"; # Added 2026-01-01

Found 11 consumers on GitHub. I'm not sure if we have a good alternative for this package
