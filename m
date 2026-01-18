From: "HU90m" <HU90m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang-server: init at 0.1.5
Date: Sun, 18 Jan 2026 17:25:20 +0000
Message-ID: <477132.rc2702585157@nixpkgs.nixlore.dev>
In-Reply-To: <477132.rc2696644690@nixpkgs.nixlore.dev>
References: <477132@nixpkgs.nixlore.dev> <477132.rc2696644690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477132#discussion_r2702585157
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [
> +    boost
> +    fmt_12
> +    mimalloc
> +    catch2_3
> +  ];
> +
> +  cmakeFlags = [ ];

Ah sorry, yes, removed
