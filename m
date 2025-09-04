From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 11:32:20 +0000
Message-ID: <440047.rc2321750408@nixpkgs.nixlore.dev>
In-Reply-To: <440047.rc2321703122@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev> <440047.rc2321703122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047#discussion_r2321750408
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

platforms should be everything i could possibly build on according to the docs. you can then mark `badPlatforms` if its broken on a given platform

see https://github.com/NixOS/nixpkgs/blob/27664b5d7a134540bf1b5844acdfe7ad0faa4b28/doc/stdenv/meta.chapter.md?plain=1#L116
