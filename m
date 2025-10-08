From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Wed, 08 Oct 2025 21:30:33 +0000
Message-ID: <448121.rc2415078820@nixpkgs.nixlore.dev>
In-Reply-To: <448121.rc2414624425@nixpkgs.nixlore.dev>
References: <448121@nixpkgs.nixlore.dev> <448121.rc2414624425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448121#discussion_r2415078820
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordlicht/package.nix b/pkgs/by-name/no/nordlicht/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    ffmpeg_4
> +    popt
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

resolved in ed83cc4006cebb0dae85b04c69731b945d7c0ad4
