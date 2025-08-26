From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Tue, 26 Aug 2025 03:08:15 +0000
Message-ID: <436806.rc2299623587@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298530334@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298530334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2299623587
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  };
> +
> +  fauLock = builtins.fromJSON (builtins.readFile ./fau-lock.json);
> +  partialLock = builtins.fromJSON (builtins.readFile ./package-lock-partial.json);
> +  lockFile = writeText "package-lock.json" (builtins.toJSON {
> +    depends = fauLock.depends ++ partialLock.depends;
> +  });
> +in

? this is not resolved, you did not do anything.
