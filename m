From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-bindgen-cli_0_2_106: init at 0.2.106
Date: Thu, 01 Jan 2026 10:16:29 +0000
Message-ID: <475122.rc2656242947@nixpkgs.nixlore.dev>
In-Reply-To: <475122.patch.643aca4fe298@nixpkgs.nixlore.dev>
References: <475122@nixpkgs.nixlore.dev> <475122.patch.643aca4fe298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475122#discussion_r2656242947
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1653,7 +1653,7 @@ mapAliases {
>    warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
>    warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
>    warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
> -  wasm-bindgen-cli = wasm-bindgen-cli_0_2_105;
> +  wasm-bindgen-cli = wasm-bindgen-cli_0_2_106;

This should probably be dropped? It's a breaking change
