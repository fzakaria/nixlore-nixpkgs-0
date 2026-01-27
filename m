From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Tue, 27 Jan 2026 16:18:00 +0000
Message-ID: <483633.rc2732803076@nixpkgs.nixlore.dev>
In-Reply-To: <483633.rc2732618883@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.rc2732618883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2732803076
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    description = "Free, open-source alternative to Screen Studio (sort of)";
> +    homepage = "https://openscreen.vercel.app";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      Renna42
> +    ];
> +    mainProgram = "openscreen";
> +  };

There is a `platforms` inherited from `electron.meta`. But looks like declare a `platforms` separately is better I think.
