From: "iWisp360" <iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 14:04:01 +0000
Message-ID: <501400.c4103406004@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#issuecomment-4103406004
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR and `webkitgtk` share the same upstream codebase. Rather than maintaining two separate top-level packages that will inevitably drift, it might make sense to:
> 
>     1. Introduce a single `webkit` package (or a shared `common.nix`) that captures the common build logic
> 
>     2. Have `webkitgtk` and `wpewebkit` as thin wrappers selecting the appropriate port via `-DPORT=GTK` / `-DPORT=WPE` + additional CMake flags
> 
> 
> This would avoid duplicating the dependency list and make future updates easier to apply to both ports at once.

Seems reasonable
