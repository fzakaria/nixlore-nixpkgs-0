From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 21:37:37 +0000
Message-ID: <530494.rc3424183964@nixpkgs.nixlore.dev>
In-Reply-To: <530494.rc3423272346@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.rc3423272346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3424183964
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fip-c/package.nix b/pkgs/by-name/fi/fip-c/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "C Interop Module utilizing the Flint Interop Protocol";
> +    homepage = "https://github.com/flint-lang/fip";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];

Okay, so can I keep the `platforms = [ "x86_64-linux" ];` or should it be removed then?
