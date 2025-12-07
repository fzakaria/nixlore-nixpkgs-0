From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.8.3 -> 25.3.0
Date: Sun, 07 Dec 2025 18:52:19 +0000
Message-ID: <466097.rc2596517033@nixpkgs.nixlore.dev>
In-Reply-To: <466097.rc2575228056@nixpkgs.nixlore.dev>
References: <466097@nixpkgs.nixlore.dev> <466097.rc2575228056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466097#discussion_r2596517033
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
> @@ -3,61 +3,71 @@
> [...]
>    meta = with lib; {
>      description = "Track your time without being tracked";
>      mainProgram = "furtherance";
> -    homepage = "https://github.com/lakoliu/Furtherance";
> +    homepage = "https://github.com/unobserved-io/Furtherance";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ CaptainJawZ ];

I added myself as maintainer and in the `maintainer-list.nix` file in a separate commit.
