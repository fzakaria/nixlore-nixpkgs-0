From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masklint: 0.3.0 -> 0.4.1
Date: Thu, 11 Dec 2025 15:12:01 +0000
Message-ID: <466465.rc2610973244@nixpkgs.nixlore.dev>
In-Reply-To: <466465.rc2594902933@nixpkgs.nixlore.dev>
References: <466465@nixpkgs.nixlore.dev> <466465.rc2594902933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466465#discussion_r2610973244
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
> @@ -16,10 +19,16 @@ rustPlatform.buildRustPackage {
> [...]
>  
> -  cargoHash = "sha256-TDk7hEZ628iUnKI0LMBtsSAVNF6BGukHwB8kh70eo4U=";
> +  cargoHash = "sha256-WZwl7fdy1HNKQU1zCwifoOvmFRr/fnsvmIG2wf6ILPY=";
> +
> +  nativeCheckInputs = [
> +    shellcheck # shells
> +    ruff # python
> +    rubocop # ruby

I tried to do it

I don't know if i did it well, it seems to work
