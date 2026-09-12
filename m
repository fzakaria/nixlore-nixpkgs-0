From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sat, 12 Sep 2026 00:16:15 +0000
Message-ID: <557896.rc3994362099@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.3a5030e3569b@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.3a5030e3569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3994362099
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -187,6 +183,16 @@
>  - `nim-2_0` & `nim-2_2` and respective aliases have been removed; please migrate to `nim` or `nim-unwrapped` (nim 2.2.10).
>  - `domoticz` has been updated from `2024.7` to `2026.x`, breaking third party applications and scripts using the old RType calls. Review the [release notes](https://github.com/domoticz/domoticz/blob/2026.2/History.txt#L398) for more information.
>  
> +- `swift` is no longer wrapped.
> +  The `NIX_SWIFTFLAGS_COMPILE` variable is no longer supported.
> +  If you need to pass custom flags to the Swift compiler, you must add them via your package’s build system.
> +  The default target version used by `swiftc` on Darwin is the operating system major version.
> +  This value may be overriden by the build system (e.g., SwiftPM defaults to 10.13 instead).

nit: overrid*d*en
