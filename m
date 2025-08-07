From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Thu, 07 Aug 2025 23:06:20 +0000
Message-ID: <431857.rc2261614133@nixpkgs.nixlore.dev>
In-Reply-To: <431857.rc2261571620@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev> <431857.rc2261571620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#discussion_r2261614133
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

@emaiax I ran the build with your changes, and it succeeded, so actually I'm not sure what to do about the value of `pname`? Maybe it's being overridden somewhere.

I'll try testing your changes locally to see if I get the same result.
