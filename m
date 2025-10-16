From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 14:29:34 +0000
Message-ID: <452440.rc2436206116@nixpkgs.nixlore.dev>
In-Reply-To: <452440.rc2435959794@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.rc2435959794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2436206116
X-GitHub-Login: cspeardev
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

Addressed in https://github.com/NixOS/nixpkgs/pull/452440/commits/a7057cbea9d005be0fa7a389e5d2997dfa66fe2b
