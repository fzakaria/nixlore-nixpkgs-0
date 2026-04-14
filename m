From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 20:04:53 +0000
Message-ID: <505206.rc3082069417@nixpkgs.nixlore.dev>
In-Reply-To: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3082069417
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ripgrep,
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "okapi-ed";

I guess `okapi-ed` stands for `okapi-editor` ? If that's the case, why not using `okapi-editor` instead ?
