From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 14:50:32 +0000
Message-ID: <452440.rc2436320710@nixpkgs.nixlore.dev>
In-Reply-To: <452440.rc2435960892@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.rc2435960892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2436320710
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    makeWrapper
> +  ];
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    dotnet-runtime_8
> +  ];
> +
> +  sourceRoot = ".";

I included this because whenever I was first attempting to build the derivation locally I kept getting the error `unpacker produced multiple directories`. After looking around, the only fix that worked was including this line.
