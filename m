From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:15:35 +0000
Message-ID: <586342.rc4547447374@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542373073@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542373073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547447374
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    done
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  pythonImportsCheck = [ "pyemf3" ];
> +
> +  meta = with lib; {

You probably mean https://github.com/NixOS/nixpkgs/issues/330563, yet both problems mentioned are gone for some time already.

I just like `with`, as it reduces redundancy, but no problem.
