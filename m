From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Wed, 09 Sep 2026 08:43:01 +0000
Message-ID: <557765.rc3966382773@nixpkgs.nixlore.dev>
In-Reply-To: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3966382773
X-GitHub-Login: doronbehar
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

Techincally, this wasn't evaluating when committed. This line should have been added in the 2nd commit - the same commit that adds the test.
