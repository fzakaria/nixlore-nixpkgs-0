From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Tue, 20 Oct 2026 01:23:57 +0000
Message-ID: <519608.rc4320546473@nixpkgs.nixlore.dev>
In-Reply-To: <519608.rc4318911607@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.rc4318911607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4320546473
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    repo = "grimoire-social";
> +    rev = "b5811d361450ebe8d863276392ad387a31d8295b";
> +    hash = "sha256-D69CEBrGshmGTyoYA8d0CYTdTtmY0xIrpFHDnI2vNdY=";
> +  };
> +  pnpm = pnpm_10;
> +  electron = electron_44;
> +
> +  packageJson = builtins.fromJSON (builtins.readFile (grimoire-src + "/package.json"));

Oh, import from derivation. I've heard of it, I just hadn't seen it abbreviated. Will fix.
