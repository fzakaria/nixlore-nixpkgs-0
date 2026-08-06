From: "mugiwarix" <mugiwarix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Thu, 06 Aug 2026 15:04:12 +0000
Message-ID: <499940.rc3729944206@nixpkgs.nixlore.dev>
In-Reply-To: <499940.rc3727995354@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.rc3727995354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r3729944206
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +  makeFlagsList = [
> +    "CHECKRA1N_NAME=${checkra1nName}"
> +  ];
> +in
> +stdenv.mkDerivation {
> +  pname = "palera1n";
> +  version = "2.2.1+unstable=2026-01-17";

Honestly I checked other pull requests that had this syntax. Did I miss any updates? (Nonetheless I fixed it).
