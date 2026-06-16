From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Tue, 16 Jun 2026 16:40:53 +0000
Message-ID: <531858.rc3422473780@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3422473780
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "crash-utility";
> +    repo = "crash";
> +    tag = finalAttrs.version;
> +    name = "crash-${finalAttrs.version}";

nit: Generally we just let this use the default, but I guess it doesn't hurt.
