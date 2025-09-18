From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xiaomi-cloud-tokens-extractor: init at 1.4.0
Date: Thu, 18 Sep 2025 18:09:31 +0000
Message-ID: <440592.rc2360584684@nixpkgs.nixlore.dev>
In-Reply-To: <440592.rc2350782144@nixpkgs.nixlore.dev>
References: <440592@nixpkgs.nixlore.dev> <440592.rc2350782144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440592#discussion_r2360584684
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix b/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/PiotrMachowski/Xiaomi-cloud-tokens-extractor";
> +    description = "Retrieves tokens for all devices connected to Xiaomi cloud and encryption keys for BLE devices";
> +    mainProgram = "token_extractor.py";

Any official rule specifically against this? That's the upstream executable name, and there are a lot of packages in `nixpkgs` that also use upstream name as-is.
