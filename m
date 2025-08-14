From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 19:07:58 +0000
Message-ID: <433675.rc2277503178@nixpkgs.nixlore.dev>
In-Reply-To: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277503178
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Arashi icon theme";
> +    homepage = "https://github.com/0hStormy/Arashi";
> +    license = licenses.gpl3;

This license is not correct: https://github.com/0hStormy/Arashi/blob/main/LICENSE

This makes me believe you copy&pasted the whole thing and didn't really go through the detail. Please do so.
