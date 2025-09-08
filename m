From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vapor: init at 4.105.0
Date: Mon, 08 Sep 2025 06:29:54 +0000
Message-ID: <440549.rc2329261175@nixpkgs.nixlore.dev>
In-Reply-To: <440549.patch.a75bf5ffce68@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev> <440549.patch.a75bf5ffce68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2329261175
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      expressive and easy-to-use foundation for your next website, API, or
> +      cloud project. Built with a non-blocking, event-driven architecture,
> +      Vapor allows you to build high-performant, scalable APIs and HTTP servers.
> +    '';
> +    homepage = "https://vapor.codes";
> +    changelog = "https://github.com/vapor/vapor/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

You need to add yourself as maintainer.
