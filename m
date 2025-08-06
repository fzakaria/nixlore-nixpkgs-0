From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Wed, 06 Aug 2025 19:07:10 +0000
Message-ID: <429133.rc2258036240@nixpkgs.nixlore.dev>
In-Reply-To: <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2258036240
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      Kawa is a general-purpose programming language that runs on the Java platform.
> +      It aims to combine the benefits of dynamic scripting languages (less boiler-plate
> +      code, fast and easy start-up, a REPL, no required compilation step) with the
> +      benefits of traditional compiled languages (fast execution, static error detection,
> +      modularity, zero-overhead Java platform integration).
> +    '';
> +    homepage = "https://www.gnu.org/software/kawa/";
> +    license = lib.licenses.mit;

The `COPYING` in the root also includes GPLv2.

```text
The Java classes (with related files and documentation) in these packages
are copyright (C) 1996-2001, 2002  Per Bothner.

These classes are distributed in the hope that they will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License [included below] for more details.

These classes are free software.  You can use and re-distribute a class
without restriction (in source or binary form) as long as you use a
version has not been modified in any way from a version released
by Per Bothner, Cygnus Solutions, or the Free Software Foundation.
(See the Kawa manual for more information.)
You may make and distribute a modified version, provided you follow
the terms of the GNU General Public License; either version 2,
or (at your option) any later version.  (Version 2 is included below.)

If you have questions, contact Per Bothner,
18651 Cynthia Avenue, Cupertino CA 95014, USA.
By email per@bothner.com.

            GNU GENERAL PUBLIC LICENSE
               Version 2, June 1991

 Copyright (C) 1989, 1991 Free Software Foundation, Inc.
... etc ...
```
