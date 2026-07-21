From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: init at 0.1.0
Date: Tue, 21 Jul 2026 19:58:16 +0000
Message-ID: <492119.rc3625303511@nixpkgs.nixlore.dev>
In-Reply-To: <492119.patch.80a55a04362e@nixpkgs.nixlore.dev>
References: <492119@nixpkgs.nixlore.dev> <492119.patch.80a55a04362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492119#discussion_r3625303511
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Platform-independent browser-grade certificate infrastructure";
> +    homepage = "https://github.com/rustls/upki/tree/main/upki";
> +    changelog = "https://github.com/rustls/upki/releases/tag/upki-${finalAttrs.version}";
> +    license = with lib.licenses; [

Use `lib.licenses.OR`
