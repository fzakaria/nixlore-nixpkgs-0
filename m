From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 20:05:32 +0000
Message-ID: <586342.rc4542718636@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542373073@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542373073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542718636
X-GitHub-Login: MiniHarinn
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

`meta.changelog` would also be nice :)
