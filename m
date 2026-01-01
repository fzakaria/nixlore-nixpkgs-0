From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 19:27:07 +0000
Message-ID: <475464.rc2656565424@nixpkgs.nixlore.dev>
In-Reply-To: <475464.rc2656527214@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev> <475464.rc2656527214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464#discussion_r2656565424
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +        https://proton.me/download/pass-cli/versions.json
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Command-line interface for Proton Pass";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    license = lib.licenses.gpl3Only;

yes, you are correct here, no source-code is available which is a prerequisite for gpl3
