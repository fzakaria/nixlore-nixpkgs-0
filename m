From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Mon, 02 Feb 2026 19:21:40 +0000
Message-ID: <485208.rc2755862837@nixpkgs.nixlore.dev>
In-Reply-To: <485208.rc2749731055@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev> <485208.rc2749731055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#discussion_r2755862837
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
> @@ -117,5 +129,6 @@ effectiveStdenv.mkDerivation rec {
>      ];
>      maintainers = with lib.maintainers; [ ttuegel ];
>      platforms = with lib.platforms; unix;
> +    broken = !(enableAccelerate -> effectiveStdenv.hostPlatform.isDarwin);

I'm just going to keep it as is until the problem RFC implementation is merged: #478539.
