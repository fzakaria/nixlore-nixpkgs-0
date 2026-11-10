From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Tue, 10 Nov 2026 08:31:48 +0000
Message-ID: <583516.rc4522665407@nixpkgs.nixlore.dev>
In-Reply-To: <583516.rc4517894342@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.rc4517894342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4522665407
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +  inherit (ouster-sdk) nativeBuildInputs;
> +
> +  buildInputs = ouster-sdk.propagatedBuildInputs;
> +
> +  build-system = [
> +    setuptools
> +    wheel

Dropping, good catch.
