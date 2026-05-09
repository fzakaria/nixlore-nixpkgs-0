From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 18:31:00 +0000
Message-ID: <514876.rc3213682325@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3213220758@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3213220758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3213682325
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    singular
> +    texinfo
> +    time
> +    topcom
> +    xz
> +  ];
> +
> +  nativeBuildInputs = [

I don't use `Em*cs` either (although the `Macaulay2` team recommends it strongly).  This should probably be an option right?  Do you know if this would be compatible with the `Em*cs` packages already on Nix?
