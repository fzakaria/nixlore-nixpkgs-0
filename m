From: "pradyuman" <pradyuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orion-browser: init at 1.1.1
Date: Mon, 13 Jul 2026 02:55:52 +0000
Message-ID: <538865.rc3567797651@nixpkgs.nixlore.dev>
In-Reply-To: <538865.rc3567533368@nixpkgs.nixlore.dev>
References: <538865@nixpkgs.nixlore.dev> <538865.rc3567533368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538865#discussion_r3567797651
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orion-browser/package.nix b/pkgs/by-name/or/orion-browser/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "WebKit-based web browser by Kagi";
> +    homepage = "https://orionbrowser.com/";

Makes sense!
