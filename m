From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 14:05:14 +0000
Message-ID: <444577.rc2365641396@nixpkgs.nixlore.dev>
In-Reply-To: <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev> <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#discussion_r2365641396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = {
> +    description = "Private, fast, and honest web browser based on Chromium";
> +    homepage = "https://helium.computer/";
> +    mainProgram = "Helium.app";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      lalit64
> +    ];

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
