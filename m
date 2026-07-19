From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pedantix: init at 1.0.0
Date: Sun, 19 Jul 2026 09:26:30 +0000
Message-ID: <543458.rc3610289928@nixpkgs.nixlore.dev>
In-Reply-To: <543458.patch.697d2eca3346@nixpkgs.nixlore.dev>
References: <543458@nixpkgs.nixlore.dev> <543458.patch.697d2eca3346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543458#discussion_r3610289928
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pedantix/package.nix b/pkgs/by-name/pe/pedantix/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The pedantic nix formatter";
> +    homepage = "https://github.com/Swarsel/pedantix";
> +    changelog = "https://github.com/Swarsel/pedantix/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit; # TODO: see with original author

Yes this is correct. I now added a LICENSE to be more explicit.
