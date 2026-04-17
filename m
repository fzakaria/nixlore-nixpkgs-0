From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 14:38:01 +0000
Message-ID: <509346.rc3101101245@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3100814693@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3100814693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3101101245
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,301 @@
> [...]
> +  passthru = {
> +    inherit
> +      python
> +      icuExtension
> +      uwsgiWithPython
> +      ;
> +    tests = {
> +      inherit (nixosTests) linkding;

nice :+1:
