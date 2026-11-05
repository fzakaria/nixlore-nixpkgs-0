From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Thu, 05 Nov 2026 17:04:22 +0000
Message-ID: <504524.rc4483489120@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3048722285@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3048722285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r4483489120
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +      mkdir -p $out/lib $out/include
> +      cp ${sharedLib} libbase91.a $out/lib/
> +      cp base91.h $out/include/
> +      runHook postInstall
> +    '';

Hi @mdaniels5757 , thank you very much for your review.
At very long last I reworked and hopefully fixed the PR.
Please would you like to give it another look.
