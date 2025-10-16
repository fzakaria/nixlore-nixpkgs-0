From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 13:39:46 +0000
Message-ID: <452440.rc2435959794@nixpkgs.nixlore.dev>
In-Reply-To: <452440.patch.2f18b541aa1d@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.patch.2f18b541aa1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2435959794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +  buildInputs = [

Can probably be removed.
