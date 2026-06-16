From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 21:15:18 +0000
Message-ID: <530494.rc3424082981@nixpkgs.nixlore.dev>
In-Reply-To: <530494.rc3423272346@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.rc3423272346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3424082981
X-GitHub-Login: coolcuber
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

No, it's not required, but we support what we can (on supported systems at least).  If you're not sure, leaving this is fine.
