From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Thu, 14 May 2026 22:06:05 +0000
Message-ID: <518310.rc3244553834@nixpkgs.nixlore.dev>
In-Reply-To: <518310.rc3220723695@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev> <518310.rc3220723695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#discussion_r3244553834
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  meta = {
> +    description = "Agent multiplexer that lives in your terminal";
> +    homepage = "https://github.com/ogulcancelik/herdr";
> +    changelog = "https://github.com/ogulcancelik/herdr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ kevinpita ];
> +    mainProgram = "herdr";
> +    platforms = lib.platforms.unix;

Updated the package to 0.5.8 and scoped `meta.platforms` to Linux only. The PR title and commit title are now `herdr: init at 0.5.8`.
