From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Tue, 14 Oct 2025 05:39:47 +0000
Message-ID: <451229.rc2427965210@nixpkgs.nixlore.dev>
In-Reply-To: <451229.rc2426294305@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.rc2426294305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2427965210
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rode-central/package.nix b/pkgs/by-name/ro/rode-central/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Applications/RODE\ Central.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Not really sure what the conclusion is, but sure I'll add `hydraPlatforms`
