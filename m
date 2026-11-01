From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onion-lang: init at 0.2.7
Date: Sun, 01 Nov 2026 21:51:18 +0000
Message-ID: <431664.rc4437502519@nixpkgs.nixlore.dev>
In-Reply-To: <431664.patch.12e6097e05e6@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev> <431664.patch.12e6097e05e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664#discussion_r4437502519
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onion-lang/package.nix b/pkgs/by-name/on/onion-lang/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Onion programming language";

Perhaps "Functional programming language"? The description shouldn't name the package per https://github.com/NixOS/Nixpkgs/blob/master/pkgs/README.md#meta-attributes
