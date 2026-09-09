From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Wed, 09 Sep 2026 09:44:20 +0000
Message-ID: <557765.rc3966926012@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3966382773@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3966382773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3966926012
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "node_modules"
> +      ];
> +    };
> +    tests = {
> +      inherit (nixosTests) zerobyte;

Hah, true. I fixed that!
