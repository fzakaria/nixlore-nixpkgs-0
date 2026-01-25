From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darkmx: init at 1.42
Date: Sun, 25 Jan 2026 14:20:08 +0000
Message-ID: <483088.rc2725569921@nixpkgs.nixlore.dev>
In-Reply-To: <483088.patch.aff7e17033f0@nixpkgs.nixlore.dev>
References: <483088@nixpkgs.nixlore.dev> <483088.patch.aff7e17033f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483088#discussion_r2725569921
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkmx/package.nix b/pkgs/by-name/da/darkmx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    description = "Decentralized communication app that utilizes Tor hidden services to allow you to easily have an anonymous, reliable, and censorship-resistant presence on the internet";
> +    homepage = "https://darkmx.app/";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "darkmx";
> +    maintainers = [ ];

New packages require a maintainer.
