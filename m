From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 20:43:10 +0000
Message-ID: <470407.rc2656599806@nixpkgs.nixlore.dev>
In-Reply-To: <470407.rc2656578553@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev> <470407.rc2656578553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#discussion_r2656599806
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux [
> +    autoPatchelfHook
> +    libgcc
> +  ];
> +
> +  buildInputs = [
> +    keyutils

Sure, I forgot that. I just tested it on Darwin, and it seems to work now.
