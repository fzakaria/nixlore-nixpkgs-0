From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 22:23:45 +0000
Message-ID: <431857.rc2261571620@nixpkgs.nixlore.dev>
In-Reply-To: <431857.patch.4a41f563b324@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev> <431857.patch.4a41f563b324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#discussion_r2261571620
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -40,7 +40,7 @@ in
>    commandLineArgs = finalCommandLineArgs;
>  
>    version = "1.3.9";
> -  pname = "cursor";
> +  pname = "code-cursor";

First of all, thank you for contributing to NixOS @emaiax, and welcome!

It seems like the pname has been this way since the package was created about 11 months ago.

Because pname is referenced within the package (including paths to build files), I don't think this change will work.

Frankly I'm not sure if `pname` needs to match the attribute name. Maybe @sarahec has some input.
