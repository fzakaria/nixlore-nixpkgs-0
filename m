From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-rs: init at 0.1.7
Date: Fri, 05 Jun 2026 13:01:33 +0000
Message-ID: <426063.rc3362788087@nixpkgs.nixlore.dev>
In-Reply-To: <426063.rc3362000460@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev> <426063.rc3362000460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063#discussion_r3362788087
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch-rs/package.nix b/pkgs/by-name/fa/fastfetch-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "fastfetch-rs";
> +  version = "0.1.6";

Hi,

Yes, it's a used and maintained app.
Sorry for the slight delay in updating.
I've been busy with other things.

Best Regards
