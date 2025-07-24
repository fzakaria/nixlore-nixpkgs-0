From: "jetjinser" <jetjinser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Thu, 24 Jul 2025 03:58:38 +0000
Message-ID: <427863.rc2227273767@nixpkgs.nixlore.dev>
In-Reply-To: <427863.rc2227240184@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.rc2227240184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2227273767
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "R7RS-small scheme implementation based on s7 scheme";
> +    homepage = "https://gitee.com/XmacsLabs/goldfish";
> +    license = lib.licenses.asl20;
> +    mainProgram = "goldfish";
> +    platforms = lib.platforms.all;

Could you please change s7's `meta.platforms` to `lib.platforms.all` and try to build s7? I don't have darwin, but I suspect s7 should be able  to build on darwin. :pray:
