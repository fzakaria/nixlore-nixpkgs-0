From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Fri, 01 May 2026 10:02:29 +0000
Message-ID: <514867.rc3172822400@nixpkgs.nixlore.dev>
In-Reply-To: <514867.r4210785122@nixpkgs.nixlore.dev>
References: <514867@nixpkgs.nixlore.dev> <514867.r4210785122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514867#discussion_r3172822400
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2133,7 +2133,7 @@ mapAliases {
>    warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
>    warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
>    wasistlos = throw "'wasistlos' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Added 2026-04-13
> -  wasm-bindgen-cli = wasm-bindgen-cli_0_2_117;
> +  wasm-bindgen-cli = wasm-bindgen-cli_0_2_120;

Can you make this a separate commit?
See https://github.com/NixOS/nixpkgs/pull/496279/commits for examples
