From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: expose mp_set_double on darwin
Date: Mon, 10 Aug 2026 19:53:38 +0000
Message-ID: <533430.rc3752875438@nixpkgs.nixlore.dev>
In-Reply-To: <533430.patch.fffd9ef94f1c@nixpkgs.nixlore.dev>
References: <533430@nixpkgs.nixlore.dev> <533430.patch.fffd9ef94f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533430#discussion_r3752875438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtommath/package.nix b/pkgs/by-name/li/libtommath/package.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-KWJy2TQ1mRMI63NgdgDANLVYgHoH6CnnURQuZcz6nQg=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

Can we make this patch unconditional?
