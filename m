From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 15:06:15 +0000
Message-ID: <444470.rc2376118974@nixpkgs.nixlore.dev>
In-Reply-To: <444470.r3263264156@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.r3263264156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376118974
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/w32api/headers.nix b/pkgs/os-specific/cygwin/w32api/headers.nix
> @@ -0,0 +1,20 @@
> [...]
> +  passthru = old.passthru or { } // {
> +    tests = { };
> +    incdir = "/include/w32api/";
> +    libdir = "/lib/w32api/";
> +  };
> +
> +  meta = old.meta // {
> +    maintainers = [ lib.maintainers.corngood ];

See above for this file too, could couple those within the cygwin pkgset together

Also please add a description block.
