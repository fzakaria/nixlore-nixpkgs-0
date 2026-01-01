From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 20:21:57 +0000
Message-ID: <470407.rc2656589944@nixpkgs.nixlore.dev>
In-Reply-To: <470407.patch.38f3cf20165f@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev> <470407.patch.38f3cf20165f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#discussion_r2656589944
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      };
> +    };
> +    updateScript = writeShellScript "update-proton-pass-cli" ''
> +      set -o errexit
> +      export PATH="${
> +        lib.makeBinPath [
> +          curl
> +          jq

turns out these are only installation dependencies for the proton script so not required
