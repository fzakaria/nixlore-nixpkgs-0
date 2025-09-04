From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 11:16:10 +0000
Message-ID: <440047.rc2321703122@nixpkgs.nixlore.dev>
In-Reply-To: <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev> <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047#discussion_r2321703122
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    homepage = "https://man.freebsd.org/cgi/man.cgi?ee%281%29";
> +    longDescription = ''
> +      An easy to use text editor. Intended to be usable with little or no
> +      instruction. Provides a terminal (curses based) interface. Features
> +      pop-up menus. Born in HP-UX, included in FreeBSD.
> +    '';
> +    license = lib.licenses.bsd2;
> +    platforms = lib.platforms.linux;

this should likely also include bsd
