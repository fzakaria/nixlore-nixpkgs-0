From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 21:34:03 +0000
Message-ID: <470035.rc2688195650@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2687645243@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2687645243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2688195650
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -0,0 +1,167 @@
> [...]
> +      rocm-comgr
> +      hsakmt
> +    ];
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "unified-runtime";
> +  inherit version;

Good catch, that's probably a left-over from an earlier attempt ^^'
