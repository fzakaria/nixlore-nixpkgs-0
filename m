From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbase: init at 0.1-unstable-2025-09-19
Date: Thu, 25 Sep 2025 07:51:20 +0000
Message-ID: <445891.rc2378099865@nixpkgs.nixlore.dev>
In-Reply-To: <445891.rc2377920445@nixpkgs.nixlore.dev>
References: <445891@nixpkgs.nixlore.dev> <445891.rc2377920445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445891#discussion_r2378099865
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbase/package.nix b/pkgs/by-name/sb/sbase/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Small, portable base system utilities from suckless.org";
> +    homepage = "https://core.suckless.org/sbase/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    mainProgram = "sbase-box";
> +    maintainers = with maintainers; [ Zaczero ];

Thank you, I'll keep that in mind for the future!
