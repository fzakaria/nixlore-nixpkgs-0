From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] z-library: init at 2.4.3
Date: Sat, 26 Jul 2025 18:58:37 +0000
Message-ID: <428181.rc2233176428@nixpkgs.nixlore.dev>
In-Reply-To: <428181.rc2230479381@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev> <428181.rc2230479381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181#discussion_r2233176428
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/z-library/package.nix b/pkgs/by-name/so/z-library/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Z-library desktop app";
> +    homepage = "https://1lib.sk/";
> +    license = lib.licenses.gpl3Only;

> I was under the impression the license was about my code.

The recipes in nixpkgs repository are licensed under the MIT license and for this PR to be submitted you must agree to also license your code under it.

> I couldn't find a license either in the downloaded archive, should i leave this blank then?

Use `lib.licenses.unfree` in that case.
