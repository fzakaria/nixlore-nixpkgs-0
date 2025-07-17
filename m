From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 18:17:14 +0000
Message-ID: <425607.rc2213995227@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213967424@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213967424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2213995227
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +  source = sources.${stdenv.hostPlatform.system} or (throw "Unsupported platform for Kiro");
> +in
> +(callPackage vscode-generic {
> +  inherit useVSCodeRipgrep;
> +  commandLineArgs = extraCommandLineArgs;
> +
> +  version = "0.1.0";

Is it perhaps some filler or something they put in there nonsensically?
