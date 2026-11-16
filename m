From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpf-check: init at 3.11.1; redumper-gui: init at 1.2.0
Date: Mon, 16 Nov 2026 03:49:20 +0000
Message-ID: <588848.rc4581790411@nixpkgs.nixlore.dev>
In-Reply-To: <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
References: <588848@nixpkgs.nixlore.dev> <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588848#discussion_r4581790411
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = {
> +    description = "Validator for the output of redumper, Aaru, DiscImageCreator and other dumping programs";
> +    homepage = "https://github.com/SabreTools/MPF";
> +    changelog = "https://github.com/SabreTools/MPF/blob/${finalAttrs.src.tag}/CHANGELIST.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ keenanweaver ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

nit: I tink `lib.platforms.unix` is equivalent.
