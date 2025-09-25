From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:29:07 +0000
Message-ID: <444470.rc2379364056@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378769049@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378769049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379364056
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    bison
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = {
> +    description = "Tool set oriented towards the creation of compilers";
> +    homepage = "https://cocom.sourceforge.net/";

I don't see any discussion about that upstream.  We could certainly try to upgrade it in nixpkgs, but this is what's currently being used in cygwin.
